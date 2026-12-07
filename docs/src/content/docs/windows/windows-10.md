---
title: Build Nod for Windows 10
description: Build the current Nod source for Windows 10 22H2 and check its local workspace and browser.
sidebar:
  order: 4
---

This community source branch lowers the Windows installer minimum to Windows 10 22H2 (build 19045) on x64. The official n8n Windows installer and PowerShell download script still require Windows 11. Build this branch to get the Windows 10 installer; the public download does not contain this change.

This branch contains community candidate `0.10.9-win10.3`, which fixes cleanup of a destroyed startup window. Focused unit and native Electron fixtures pass. A personal package was installed on one Windows 10 PC, with 18 installed files compared. Its chat interface opened with preserved history. The local runtime became ready, with workspace and browser containers running.

This publication covers source and documentation. The personal package configured for drive F: is unpublished and is not a universal installer. Manual user acceptance is pending. The full Windows settings suite is not entirely green. Models, connected accounts, audio, coexistence, and uninstall remain unqualified. The seven offline lots and three cleanup checks belong to `win10.2`, not the installed `win10.3` package.

The local assistant still needs WSL 2, hardware virtualization and enough free space for its private computer. Connecting to a server needs only the desktop app. A successful installation alone does not establish that the workspace and browser work on a particular Windows 10 PC.

## Prepare the build

Use the [Windows build requirements](https://nod.n8n.io/docs/deploy/desktop-app/#build-the-app): Node.js 24.21.0 or newer, pnpm 10.34.5, Go 1.26.8, NSIS, Visual Studio C++ tools and a Linux x64 Docker builder. The builder prepares the matching runtime archive; the Windows machine packages the application. Keep the archive from the same source revision next to the installer.

On the Linux builder, run:

```sh
pnpm install --frozen-lockfile
pnpm --dir desktop install --frozen-lockfile
pnpm run desktop:windows:prepare
```

Copy `.local/windows-runtime-assets` to the same relative path in this source checkout on Windows. Then run:

```powershell
pnpm install --frozen-lockfile
pnpm --dir desktop install --frozen-lockfile
pnpm run build
pnpm run desktop:windows:build
```

The output is `dist/windows/nod-Setup-x64.exe` and `dist/windows/nod-Runtime-win32-x64.tar.gz`, with hashes and `release-win32-x64.json`. Run the installer from a normal Windows account. A build without signing configuration is unsigned. This community edition does not claim n8n GmbH as its publisher.

## Check the local features

Run `winver` and `wsl --status` before installing. The Windows build must be 19045 or newer and WSL must report version 2 as its default. If WSL is missing, Nod offers to install it and Windows may require administrator approval and a restart.

After setup, connect a model and verify a chat reply, a workspace file operation and a browser task. Check each result in the app. A chat reply alone does not verify the workspace or browser containers.

Nod still checks for newer releases on Windows 10. When one is available, it explains that the release needs a new Windows 10 build. It does not download or run the official Windows 11 installer. To update, build a newer source revision with this adaptation and install its matching installer and runtime archive. Back up the Nod profile and Vault key before changing versions.

## If WSL times out

A `TimeoutError` or an error ending in `CreateVm/ERROR_TIMEOUT` means WSL did not finish starting in time. WSL may already be installed. Nod keeps the original Windows error and its details, and these timeouts do not trigger a request to reinstall WSL.

The workspace and browser remain unavailable until their private computer starts successfully. Inspect the reported WSL error before retrying. Restarting Windows may clear stalled virtualization state; whether it helps depends on the cause. After troubleshooting, repeat the workspace and browser checks above to establish that the local features work.

## Community identity and public defaults

The public build is named **Nod Windows 10 Community**, with installation ID `nod-windows10-community`. Its default app folder is `%LOCALAPPDATA%\Programs\Nod Windows 10 Community`. Its default profile is `%APPDATA%\nod-windows10-community`. No personal drive is embedded when the build path options are absent.

The app version stays `0.10.9`; the default community revision is `0.10.9-win10.3`. The package and release metadata retain the upstream version and repository, the source commit, and the modified Windows 10 markers. Runtime filenames and the upstream runtime tag remain compatible with the matching runtime archive. The engine includes the upstream LICENSE, NOTICE and component licenses.

The build does not embed `NOD_TRACES_TOKEN` or an official-release marker, even if those environment values were inherited. `NOD_RELEASE_BUILD=true` requests artifact signing only. A custom update source is included only when `NOD_DESKTOP_UPDATE_SOURCE_URL` is explicitly supplied as a credential-free HTTPS URL.

The installer uses separate Community shortcuts, registry keys, an installation marker and `Uninstall-Nod-Windows10-Community.exe`. It refuses an upstream or earlier local installation folder. Uninstalling Community does not remove upstream install keys or the separate data profile. An old Community uninstaller only removes the active Community registry identity when its saved install folder still matches.

### Shared sign-in links

Both editions use `nod://` for private sign-in callbacks. Windows has one active handler for that protocol. The installer warns when another per-user Nod executable currently owns it. Starting an edition can change the handler, so open the intended edition before connecting an account and avoid running both at the same time.

Community uninstall removes the per-user protocol registration only if its executable is still the exact registered command target. It leaves another application's registration intact. It does not restore an older per-user handler. Open the remaining edition to register it again.

## Choose a local app and profile folder

Set these options before building when this PC should keep its existing profile on F:. They are local choices, not defaults required on another PC.

```powershell
$env:NOD_WINDOWS_INSTALL_DIR = 'F:\Nod\app-community'
$env:NOD_WINDOWS_DATA_ROOT = 'F:\Nod\data'
$env:NOD_WINDOWS_COMMUNITY_VERSION = '0.10.9-win10.3'
pnpm run desktop:windows:build
```

`NOD_WINDOWS_INSTALL_DIR` changes the installer's default app folder. `NOD_WINDOWS_DATA_ROOT` sets the marked package's `nodBuild.dataRoot` and the installer's WSL restart-marker folder. Both must be absolute Windows paths. The app and data folders must be separate, and neither may contain the other.

`NOD_WINDOWS_COMMUNITY_VERSION` must match the app version and end in `-win10.N`, such as `0.10.9-win10.3`. Remove these environment overrides for a build using the public defaults.

For this local layout, the older `F:\Nod\app` installation and its upstream registry keys remain intact. The new app uses `F:\Nod\app-community` and explicitly reuses `F:\Nod\data`. The recipe does not copy, move or delete an existing profile. Stop the old edition before the new one opens the shared profile, and keep a profile and Vault-key backup before upgrading. An older app is not guaranteed to understand a profile already migrated by a newer version.

Regular upstream packages ignore the community data-root setting. A relative or invalid data-root value in a marked Windows 10 package fails before startup.

## Temporary files and window recovery

A marked Windows 10 package creates `temp` under its configured profile root before opening a window. Its temporary environment and Electron temporary folder use that folder, including when Nod starts from the Start menu. Chromium session data is explicitly kept at the existing profile root, so its saved cookies and local storage keep their location. This does not move temporary files that other applications already created.

If a window fails to load, its preload fails or its renderer stops, Nod records that specific cause in the startup log and shows an error dialog. Select **Reopen window** to open recovery again. Nod does not unlock saved keys or start another background service until the replacement window reports that it is ready.

The community update policy follows this marked modified package on Windows 11 too. Nod announces newer upstream releases and explains that a matching community Windows build is required; it never replaces the modified package with an official installer automatically.
