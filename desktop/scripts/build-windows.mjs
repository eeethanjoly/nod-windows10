import { copyEngineSource } from './engine-source.mjs';
import { cp, mkdir, readFile, rename, rm, stat, writeFile } from 'node:fs/promises';
import { dirname, isAbsolute, join, relative, resolve } from 'node:path';
import { fileURLToPath } from 'node:url';
import { packager } from '@electron/packager';
import { assetHash } from '../runtime/assets.mjs';
import { copyBundleSource, copyEngineDependencies } from './engine-dependencies.mjs';
import { buildDesktopUI } from './build-ui.mjs';
import { copyPostgres } from './postgres-binaries.mjs';
import { copyAgentDesktop, hardenElectron, run } from './release-tools.mjs';
import { signWindowsFiles, windowsCodeFiles } from './windows-signing.mjs';

if (process.platform !== 'win32' || process.arch !== 'x64')
  throw new Error('Build the Windows app on Windows x64.');
const root = resolve(dirname(fileURLToPath(import.meta.url)), '../..');
const output = join(root, 'dist/windows');
const stage = join(root, 'dist/windows-staging');
const source = join(stage, 'app');
const engine = join(stage, 'engine');
const assets = resolve(
  process.env.NOD_RUNTIME_ASSETS || join(root, '.local/windows-runtime-assets'),
);
const configuration = JSON.parse(await readFile(join(root, 'desktop/package.json'), 'utf8'));
const electronChecksums = JSON.parse(
  await readFile(join(root, 'desktop/node_modules/electron/checksums.json')),
);
const signed = process.env.NOD_RELEASE_BUILD === 'true';
const communityId = 'nod-windows10-community';
const productName = 'Nod Windows 10 Community';
function localPath(name) {
  const value = process.env[name];
  if (value === undefined) return undefined;
  if (!isAbsolute(value) || /[$"\u0000-\u001f]/.test(value))
    throw new Error(
      name + ' must be an absolute Windows path without $, quotes or control characters.',
    );
  return resolve(value);
}
const installDir = localPath('NOD_WINDOWS_INSTALL_DIR');
const dataRoot = localPath('NOD_WINDOWS_DATA_ROOT');
const contains = (parent, child) => {
  const path = relative(parent, child);
  return path === '' || (path !== '..' && !path.startsWith('..\\') && !isAbsolute(path));
};
if (installDir && dataRoot && (contains(installDir, dataRoot) || contains(dataRoot, installDir)))
  throw new Error('The Windows installation and data directories must be separate.');
const updateSourceUrl = process.env.NOD_DESKTOP_UPDATE_SOURCE_URL;
if (
  updateSourceUrl &&
  (!URL.canParse(updateSourceUrl) ||
    new URL(updateSourceUrl).protocol !== 'https:' ||
    new URL(updateSourceUrl).username ||
    new URL(updateSourceUrl).password ||
    /[?#]/.test(updateSourceUrl))
)
  throw new Error('The desktop update source must be a credential-free HTTPS URL.');
const manifest = JSON.parse(await readFile(join(assets, 'manifest.json'), 'utf8'));
if (
  manifest.platform !== 'win32-x64' ||
  (await stat(join(assets, 'guest.tar.gz'))).size !== manifest.guest.bytes ||
  (await assetHash(join(assets, 'guest.tar.gz'))) !== manifest.guest.sha256
)
  throw new Error('The Windows runtime failed its integrity check.');
await rm(stage, { recursive: true, force: true });
await mkdir(source, { recursive: true });
await mkdir(engine, { recursive: true });
await mkdir(output, { recursive: true });
await copyEngineSource({ root, target: engine, platform: 'win32' });
await copyEngineDependencies({ root, target: engine, platform: 'win32', arch: 'x64' });
await copyPostgres({ target: engine, platform: 'win32', arch: 'x64' });
const visualRuntime = (
  await run(
    join(process.env['ProgramFiles(x86)'], 'Microsoft Visual Studio/Installer/vswhere.exe'),
    [
      '-latest',
      '-products',
      '*',
      '-find',
      'VC\\Redist\\MSVC\\*\\x64\\Microsoft.VC*.CRT\\vcruntime140.dll',
    ],
    { output: 'stdout' },
  )
)
  .split(/\r?\n/)
  .filter(Boolean)
  .sort((left, right) => left.localeCompare(right, 'en', { numeric: true }))
  .at(-1);
if (!visualRuntime)
  throw new Error('The Windows build needs the Visual C++ runtime files from Visual Studio.');
await cp(dirname(visualRuntime), join(engine, 'postgres/bin'), { recursive: true });
console.log('Windows engine files prepared.');
for (const path of ['main', 'preload'])
  await copyBundleSource(join(root, 'desktop', path), join(source, path));
await buildDesktopUI(join(source, 'ui'));
const runtime = join(engine, 'windows-runtime');
await mkdir(join(runtime, 'bin'), { recursive: true });
await run(
  'go',
  [
    'build',
    '-trimpath',
    '-ldflags=-s -w -H=windowsgui',
    '-o',
    join(runtime, 'bin/docker.exe'),
    join(root, 'desktop/runtime/wsl-docker_windows.go'),
  ],
  { env: { ...process.env, GOOS: 'windows', GOARCH: 'amd64', CGO_ENABLED: '0' }, timeout: 300_000 },
);
console.log('Windows transport built.');
configuration.version = process.env.NOD_DESKTOP_VERSION || configuration.version;
if (!/^(0|[1-9]\d*)\.(0|[1-9]\d*)\.(0|[1-9]\d*)$/.test(configuration.version))
  throw new Error('The Windows release version is invalid.');
const communityVersion =
  process.env.NOD_WINDOWS_COMMUNITY_VERSION || `${configuration.version}-win10.3`;
if (
  !/^(0|[1-9]\d*)\.(0|[1-9]\d*)\.(0|[1-9]\d*)-win10\.(0|[1-9]\d*)$/.test(communityVersion) ||
  !communityVersion.startsWith(`${configuration.version}-win10.`)
)
  throw new Error('The community version must match the app version and end with -win10.N.');
configuration.name = communityId;
configuration.productName = productName;
configuration.description = 'Community Windows 10 build of Nod from n8n-io/nod';
manifest.releaseTag = `nod-v${configuration.version}`;
const electronVersion = configuration.devDependencies.electron;
configuration.nodBuild = {
  source: await run('git', ['-C', root, 'rev-parse', 'HEAD'], { output: 'stdout' }),
  builtAt: new Date().toISOString(),
  platform: 'win32-x64',
  ...(updateSourceUrl ? { updateSourceUrl } : {}),
  id: communityId,
  productName,
  communityVersion,
  upstreamVersion: configuration.version,
  upstreamRepository: 'n8n-io/nod',
  modified: true,
  windows10: true,
  ...(dataRoot ? { dataRoot } : {}),
};
delete configuration.devDependencies;
delete configuration.scripts;
await writeFile(join(source, 'package.json'), JSON.stringify(configuration, null, 2));
const [application] = await packager({
  dir: source,
  out: output,
  name: configuration.productName,
  executableName: 'nod',
  appVersion: configuration.version,
  electronVersion,
  download: { checksums: electronChecksums },
  platform: 'win32',
  arch: 'x64',
  appCopyright: 'Copyright 2026 n8n GmbH and Nod contributors',
  win32metadata: {
    CompanyName: 'Nod Windows 10 Community contributors',
    ProductName: productName,
    FileDescription: productName,
  },
  icon: join(root, 'desktop/assets/nod.ico'),
  asar: false,
  prune: false,
  overwrite: true,
});
console.log('Windows application packaged.');
await rename(engine, join(application, 'resources/engine'));
await hardenElectron(join(application, 'nod.exe'));
await copyAgentDesktop(application, 'win32', 'x64');
if (signed) await signWindowsFiles(await windowsCodeFiles(application));
const installedRuntime = join(application, 'resources/engine/windows-runtime');
manifest.transport = {
  file: 'bin/docker.exe',
  sha256: await assetHash(join(installedRuntime, 'bin/docker.exe')),
};
await writeFile(join(installedRuntime, 'manifest.json'), JSON.stringify(manifest, null, 2));
await cp(join(assets, 'guest.tar.gz'), join(output, 'nod-Runtime-win32-x64.tar.gz'));
const installer = join(output, 'nod-Setup-x64.exe');
const nsis =
  process.env.NOD_NSIS ||
  join(process.env['ProgramFiles(x86)'] || 'C:\\Program Files (x86)', 'NSIS/makensis.exe');
console.log('Building the Windows installer.');
await run(
  nsis,
  [
    `/DAPP_DIR=${application}`,
    `/DOUTPUT=${installer}`,
    `/DVERSION=${configuration.version}`,
    `/DCOMMUNITY_VERSION=${communityVersion}`,
    ...(installDir ? [`/DDEFAULT_INSTALL_DIR=${installDir}`] : []),
    ...(dataRoot ? [`/DDATA_ROOT=${dataRoot}`] : []),
    `/DICON=${join(root, 'desktop/assets/nod.ico')}`,
    ...(signed
      ? [
          `/DNODE=${process.execPath}`,
          `/DSIGNER=${join(root, 'desktop/scripts/windows-signing.mjs')}`,
        ]
      : []),
    join(root, 'desktop/scripts/windows-installer.nsi'),
  ],
  { timeout: 1_200_000 },
);
if (signed) await signWindowsFiles([installer]);
await writeFile(
  join(output, 'SHA256SUMS'),
  `${await assetHash(installer)}  nod-Setup-x64.exe\n${await assetHash(join(output, 'nod-Runtime-win32-x64.tar.gz'))}  nod-Runtime-win32-x64.tar.gz\n`,
);
console.log(`Windows installer ready: ${installer}`);

const guest = join(output, 'nod-Runtime-win32-x64.tar.gz');
await writeFile(
  join(output, 'release-win32-x64.json'),
  JSON.stringify(
    {
      version: configuration.version,
      id: communityId,
      productName,
      communityVersion,
      upstreamVersion: configuration.version,
      upstreamRepository: 'n8n-io/nod',
      modified: true,
      windows10: true,
      source: configuration.nodBuild.source,
      platform: 'win32-x64',
      ...(updateSourceUrl ? { updateSourceUrl } : {}),
      signing: { mode: signed ? 'artifact-signing' : 'unsigned' },
      installer: {
        file: 'nod-Setup-x64.exe',
        bytes: (await stat(installer)).size,
        sha256: await assetHash(installer),
      },
      runtime: {
        file: 'nod-Runtime-win32-x64.tar.gz',
        bytes: (await stat(guest)).size,
        sha256: await assetHash(guest),
      },
    },
    null,
    2,
  ) + '\n',
);
