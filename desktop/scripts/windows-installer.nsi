Unicode true
!include "MUI2.nsh"
!include "x64.nsh"
!include "FileFunc.nsh"
!define COMMUNITY_APP_ID "nod-windows10-community"
!define COMMUNITY_PRODUCT_NAME "Nod Windows 10 Community"
!ifndef COMMUNITY_VERSION
  !define COMMUNITY_VERSION "${VERSION}-win10.2"
!endif
!ifndef DEFAULT_INSTALL_DIR
  !define DEFAULT_INSTALL_DIR "$LOCALAPPDATA\Programs\Nod Windows 10 Community"
!endif
!ifndef DATA_ROOT
  !define DATA_ROOT "$APPDATA\nod-windows10-community"
!endif
Var ProtocolNoticeShown
Name "${COMMUNITY_PRODUCT_NAME}"
VIProductVersion "${VERSION}.0"
VIAddVersionKey /LANG=1033 "ProductName" "${COMMUNITY_PRODUCT_NAME}"
VIAddVersionKey /LANG=1033 "FileDescription" "Community Windows 10 build of Nod"
VIAddVersionKey /LANG=1033 "ProductVersion" "${COMMUNITY_VERSION}"
VIAddVersionKey /LANG=1033 "FileVersion" "${VERSION}"
VIAddVersionKey /LANG=1033 "LegalCopyright" "Copyright 2026 n8n GmbH and Nod contributors"
OutFile "${OUTPUT}"
InstallDir "${DEFAULT_INSTALL_DIR}"
InstallDirRegKey HKCU "Software\${COMMUNITY_APP_ID}" "InstallDir"
RequestExecutionLevel user
SetCompressor /SOLID zlib
!ifdef SIGNER
  !uninstfinalize '"${NODE}" "${SIGNER}" "%1"' = 0
!endif
ShowInstDetails hide
AutoCloseWindow true
!define MUI_ICON "${ICON}"
!define MUI_UNICON "${ICON}"
!define MUI_ABORTWARNING
!define MUI_PAGE_CUSTOMFUNCTION_LEAVE CheckInstallDirectory
!insertmacro MUI_PAGE_DIRECTORY
!insertmacro MUI_PAGE_INSTFILES
!insertmacro MUI_UNPAGE_CONFIRM
!insertmacro MUI_UNPAGE_INSTFILES
!insertmacro MUI_LANGUAGE "English"

Function .onInit
  ${IfNot} ${IsNativeAMD64}
    MessageBox MB_ICONSTOP "Sorry, Nod requires Windows 10 22H2 or later on an Intel or AMD x64 computer. Windows on Arm is not supported." /SD IDOK
    SetErrorLevel 1
    Abort
  ${EndIf}
  ReadRegStr $0 HKLM "Software\Microsoft\Windows NT\CurrentVersion" "CurrentBuildNumber"
  ${If} $0 < 19045
    MessageBox MB_ICONSTOP "Sorry, Nod requires Windows 10 22H2 (build 19045) or later." /SD IDOK
    SetErrorLevel 1
    Abort
  ${EndIf}
FunctionEnd

Function .onInstSuccess
  IfRebootFlag 0 launch
    IfSilent 0 restart_question
      SetErrorLevel 3010
      Goto installed
    restart_question:
    MessageBox MB_YESNO|MB_ICONQUESTION "Nod is installed. Restart your PC now to finish installing WSL?$\r$\n$\r$\nNod's browser and workspace start after the restart. Until then, you can already chat with Nod." IDNO launch
    WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\RunOnce" "${COMMUNITY_APP_ID}" '"$INSTDIR\nod.exe"'
    Reboot
  launch:
  IfSilent installed
  Exec '"$INSTDIR\nod.exe"'
  installed:
FunctionEnd

Function .onRebootFailed
  Exec '"$INSTDIR\nod.exe"'
FunctionEnd

Function InstallWsl
  IfSilent 0 wsl_check
    ${GetParameters} $0
    ClearErrors
    ${GetOptions} $0 "/WSL" $1
    IfErrors wsl_done
  wsl_check:
  nsExec::Exec `"$WINDIR\Sysnative\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -NonInteractive -Command "$$p=Start-Process -FilePath (Join-Path $$env:SYSTEMROOT 'System32\wsl.exe') -ArgumentList '--status' -WindowStyle Hidden -PassThru; $$null=$$p.Handle; if (-not $$p.WaitForExit(15000)) { exit 0 }; exit $$p.ExitCode"`
  Pop $0
  StrCmp $0 "error" wsl_done
  StrCmp $0 "0" wsl_done
  MessageBox MB_YESNO|MB_ICONQUESTION "Nod runs its private browser and workspace in Windows Subsystem for Linux (WSL), which isn't on this PC yet.$\r$\n$\r$\nInstall it now? Windows asks for administrator approval, and you restart your PC afterwards." /SD IDYES IDNO wsl_done
  DetailPrint "Installing Windows Subsystem for Linux..."
  nsExec::Exec `"$WINDIR\Sysnative\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -NonInteractive -Command "$$ErrorActionPreference='Stop'; try { $$p=Start-Process -FilePath (Join-Path $$env:SYSTEMROOT 'System32\wsl.exe') -ArgumentList '--install','--no-distribution','--web-download' -Verb RunAs -Wait -PassThru } catch { exit 1223 }; exit $$p.ExitCode"`
  Pop $0
  StrCmp $0 "0" 0 wsl_done
  SetRebootFlag true
  CreateDirectory "${DATA_ROOT}"
  FileOpen $1 "${DATA_ROOT}\wsl-installer.json" w
  FileWrite $1 '{"trigger":"installer"}'
  FileClose $1
  wsl_done:
  ClearErrors
FunctionEnd

!macro PROTOCOL_OWNER UN ROOT
Function ${UN}ProtocolOwner
  ClearErrors
  ReadRegStr $0 ${ROOT} "Software\Classes\nod\shell\open\command" ""
  IfErrors protocol_none
  StrCmp $0 "" protocol_none
  System::Call 'shell32::CommandLineToArgvW(w r0, *i .r1) p .r2'
  StrCmp $2 "0" protocol_other
  StrCmp $1 "0" protocol_release
  System::Call '*$2(p .r3)'
  System::Call '*$3(&w${NSIS_MAX_STRLEN} .r4)'
  System::Call 'kernel32::LocalFree(p r2)'
  StrCmp $4 "$INSTDIR\nod.exe" protocol_owned protocol_other
  protocol_release:
    System::Call 'kernel32::LocalFree(p r2)'
  protocol_other:
    Push "other"
    Return
  protocol_owned:
    Push "owned"
    Return
  protocol_none:
    Push "none"
FunctionEnd
!macroend
!insertmacro PROTOCOL_OWNER "" HKCU
!insertmacro PROTOCOL_OWNER "un." HKCU

Function CheckInstallDirectory
  GetFullPathName $2 "${DATA_ROOT}"
  GetFullPathName $3 "$INSTDIR"
  StrCmp $2 $3 directory_unsafe
  StrLen $4 $2
  IntOp $4 $4 + 1
  StrCpy $5 $3 $4
  StrCmp $5 "$2\" directory_unsafe
  StrLen $4 $3
  IntOp $4 $4 + 1
  StrCpy $5 $2 $4
  StrCmp $5 "$3\" directory_unsafe
  IfFileExists "$INSTDIR\.nod-installation" directory_legacy
  IfFileExists "$INSTDIR\.nod-windows10-community-installation" 0 directory_check
  ClearErrors
  FileOpen $0 "$INSTDIR\.nod-windows10-community-installation" r
  IfErrors directory_invalid
  FileRead $0 $1
  FileClose $0
  StrCmp $1 "${COMMUNITY_APP_ID}-win32-x64" directory_ready directory_invalid
  directory_check:
  FindFirst $0 $1 "$INSTDIR\*"
  directory_next:
    StrCmp $1 "" directory_empty
    StrCmp $1 "." directory_continue
    StrCmp $1 ".." directory_continue
    FindClose $0
    MessageBox MB_ICONSTOP "Choose an empty folder for ${COMMUNITY_PRODUCT_NAME}. The selected folder contains other files." /SD IDOK
    SetErrorLevel 1
    Abort
  directory_continue:
    FindNext $0 $1
    Goto directory_next
  directory_empty:
    FindClose $0
  directory_ready:
    StrCmp $ProtocolNoticeShown "1" directory_done
    Call ProtocolOwner
    Pop $0
    StrCmp $0 "other" 0 directory_done
    StrCpy $ProtocolNoticeShown "1"
    DetailPrint "Another app currently handles nod:// links."
    IfSilent directory_done
    MessageBox MB_OK|MB_ICONINFORMATION "Another Nod installation currently handles nod:// links. Starting ${COMMUNITY_PRODUCT_NAME} can register those links for this edition. Before connecting an account, open the edition you intend to use. Avoid using both editions at the same time." /SD IDOK
  directory_done:
    SetErrorLevel 0
    ClearErrors
    Return
  directory_unsafe:
    MessageBox MB_ICONSTOP "Choose separate folders for the app and its data. Neither folder may contain the other." /SD IDOK
    SetErrorLevel 1
    Abort
  directory_legacy:
    MessageBox MB_ICONSTOP "This folder belongs to an upstream or earlier local Nod installation. Choose a separate folder for ${COMMUNITY_PRODUCT_NAME}. Your existing installation and profile will be kept." /SD IDOK
    SetErrorLevel 1
    Abort
  directory_invalid:
    MessageBox MB_ICONSTOP "The Community installation marker is invalid. Choose an empty folder." /SD IDOK
    SetErrorLevel 1
    Abort
FunctionEnd

!macro CLOSE_NOD UN
Function ${UN}CloseNod
  IfFileExists "$INSTDIR\nod.exe" 0 nod_closed
  StrCpy $1 0
  nod_check:
    ClearErrors
    FileOpen $0 "$INSTDIR\nod.exe" a
    IfErrors nod_running
    FileClose $0
    Goto nod_closed
  nod_running:
    IntCmp $1 0 0 nod_wait nod_wait
    MessageBox MB_OKCANCEL|MB_ICONINFORMATION "Nod is still running. Select OK to quit Nod and continue." /SD IDOK IDOK nod_quit
    SetErrorLevel 1
    Abort
  nod_quit:
    DetailPrint "Waiting for Nod to quit..."
    Exec '"$INSTDIR\nod.exe" --quit'
  nod_wait:
    IntOp $1 $1 + 1
    IntCmp $1 240 nod_stuck 0 nod_stuck
    Sleep 500
    Goto nod_check
  nod_stuck:
    MessageBox MB_RETRYCANCEL|MB_ICONEXCLAMATION "Nod is still running. Select its icon at the right of the taskbar, choose Quit Nod, then select Retry." /SD IDCANCEL IDRETRY nod_retry
    SetErrorLevel 1
    Abort
  nod_retry:
    StrCpy $1 1
    Goto nod_check
  nod_closed:
  System::Call 'Kernel32::SetEnvironmentVariable(t "NOD_INSTALL_DIR", t "$INSTDIR")i'
  nsExec::Exec `"$SYSDIR\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -NonInteractive -Command "Get-CimInstance Win32_Process -Filter 'Name=''postgres.exe''' | Where-Object { $$_.ExecutablePath -and $$_.ExecutablePath.StartsWith($$env:NOD_INSTALL_DIR + '\', 'OrdinalIgnoreCase') } | ForEach-Object { Stop-Process -Id $$_.ProcessId -Force -ErrorAction SilentlyContinue }"`
  Pop $0
  ClearErrors
FunctionEnd
!macroend
!insertmacro CLOSE_NOD ""
!insertmacro CLOSE_NOD "un."

Section "${COMMUNITY_APP_ID}"
  Call CheckInstallDirectory
  Call CloseNod
  SetShellVarContext current
  SetOutPath "$INSTDIR"
  FileOpen $0 "$INSTDIR\.nod-windows10-community-installation" w
  FileWrite $0 "${COMMUNITY_APP_ID}-win32-x64"
  FileClose $0
  IfErrors 0 directory_marked
    SetErrorLevel 1
    Abort
  directory_marked:
  WriteUninstaller "$INSTDIR\Uninstall-Nod-Windows10-Community.exe"
  RMDir /r "$INSTDIR\previous-resources"
  IfFileExists "$INSTDIR\resources\*.*" 0 resources_moved
    ClearErrors
    Rename "$INSTDIR\resources" "$INSTDIR\previous-resources"
    IfErrors 0 resources_moved
      MessageBox MB_ICONSTOP "Nod could not replace the files of its previous version. Close any program that has files open in the Nod folder, then run this installer again." /SD IDOK
      SetErrorLevel 1
      Abort
  resources_moved:
  File /r /x "guest.tar.gz" "${APP_DIR}\*"
  Rename "$INSTDIR\previous-resources\engine\windows-runtime\guest.tar.gz" "$INSTDIR\resources\engine\windows-runtime\guest.tar.gz"
  RMDir /r "$INSTDIR\previous-resources"
  IfFileExists "$EXEDIR\nod-Runtime-win32-x64.tar.gz" 0 runtime_copied
    ClearErrors
    CopyFiles /SILENT "$EXEDIR\nod-Runtime-win32-x64.tar.gz" "$INSTDIR\resources\engine\windows-runtime\guest.tar.gz"
    IfErrors 0 runtime_copied
      MessageBox MB_ICONSTOP "Nod could not copy its runtime. Check free disk space, then run this installer again." /SD IDOK
      SetErrorLevel 1
      Abort
  runtime_copied:
  CreateDirectory "$SMPROGRAMS\${COMMUNITY_PRODUCT_NAME}"
  CreateShortcut "$SMPROGRAMS\${COMMUNITY_PRODUCT_NAME}\${COMMUNITY_PRODUCT_NAME}.lnk" "$INSTDIR\nod.exe"
  CreateShortcut "$SMPROGRAMS\${COMMUNITY_PRODUCT_NAME}\Uninstall.lnk" "$INSTDIR\Uninstall-Nod-Windows10-Community.exe"
  CreateShortcut "$DESKTOP\${COMMUNITY_PRODUCT_NAME}.lnk" "$INSTDIR\nod.exe"
  WriteRegStr HKCU "Software\${COMMUNITY_APP_ID}" "InstallDir" "$INSTDIR"
  WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\${COMMUNITY_APP_ID}" "DisplayName" "${COMMUNITY_PRODUCT_NAME}"
  WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\${COMMUNITY_APP_ID}" "DisplayVersion" "${COMMUNITY_VERSION}"
  WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\${COMMUNITY_APP_ID}" "Publisher" "Nod Windows 10 Community contributors"
  WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\${COMMUNITY_APP_ID}" "UninstallString" '"$INSTDIR\Uninstall-Nod-Windows10-Community.exe"'
  WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\${COMMUNITY_APP_ID}" "InstallLocation" "$INSTDIR"
  WriteRegDWORD HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\${COMMUNITY_APP_ID}" "NoModify" 1
  WriteRegDWORD HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\${COMMUNITY_APP_ID}" "NoRepair" 1
  Call InstallWsl
SectionEnd

Section "Uninstall"
  ClearErrors
  FileOpen $0 "$INSTDIR\.nod-windows10-community-installation" r
  IfErrors invalid_installation
  FileRead $0 $1
  FileClose $0
  StrCmp $1 "${COMMUNITY_APP_ID}-win32-x64" 0 invalid_installation
  Call un.CloseNod
  SetShellVarContext current
  Call un.ProtocolOwner
  Pop $0
  StrCmp $0 "owned" 0 protocol_kept
    DeleteRegKey HKCU "Software\Classes\nod"
  protocol_kept:
  ReadRegStr $0 HKCU "Software\${COMMUNITY_APP_ID}" "InstallDir"
  StrCmp $0 "$INSTDIR" 0 identity_kept
    Delete "$DESKTOP\${COMMUNITY_PRODUCT_NAME}.lnk"
    Delete "$SMPROGRAMS\${COMMUNITY_PRODUCT_NAME}\${COMMUNITY_PRODUCT_NAME}.lnk"
    Delete "$SMPROGRAMS\${COMMUNITY_PRODUCT_NAME}\Uninstall.lnk"
    RMDir "$SMPROGRAMS\${COMMUNITY_PRODUCT_NAME}"
    DeleteRegKey HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\${COMMUNITY_APP_ID}"
    DeleteRegKey HKCU "Software\${COMMUNITY_APP_ID}"
  identity_kept:
    RMDir /r "$INSTDIR"
    Goto uninstall_done
  invalid_installation:
    MessageBox MB_ICONSTOP "The Community installation marker is missing or invalid. No app files or settings were removed." /SD IDOK
    SetErrorLevel 1
    Abort
  uninstall_done:
SectionEnd
