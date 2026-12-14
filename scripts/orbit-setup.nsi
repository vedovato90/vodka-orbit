; Orbit installer (VODKA + Orbit). Per-user, no admin.
; Build: makensis /DSTAGE=<folder with the portable files> /DOUTFILE=<Orbit-Setup-x.y.z.exe> /DVERSION=x.y.z scripts\orbit-setup.nsi
Unicode true
!ifndef VERSION
  !define VERSION "1.3.0"
!endif
!ifndef STAGE
  !error "Pass /DSTAGE=<folder>"
!endif
!ifndef OUTFILE
  !define OUTFILE "Orbit-Setup-${VERSION}.exe"
!endif
!define UNINST_KEY "Software\Microsoft\Windows\CurrentVersion\Uninstall\VODKA-Orbit"

Name "Orbit ${VERSION}"
OutFile "${OUTFILE}"
Icon "..\launcher-orbit\src-tauri\icons\icon.ico"
UninstallIcon "..\launcher-orbit\src-tauri\icons\icon.ico"
InstallDir "$LOCALAPPDATA\VODKA-Orbit"
RequestExecutionLevel user
SetCompressor /SOLID lzma
!include "MUI2.nsh"
!define MUI_ICON "..\launcher-orbit\src-tauri\icons\icon.ico"
!define MUI_UNICON "..\launcher-orbit\src-tauri\icons\icon.ico"
!define MUI_FINISHPAGE_RUN "$INSTDIR\Orbit.exe"
!insertmacro MUI_PAGE_LICENSE "..\LICENSE"
!insertmacro MUI_PAGE_DIRECTORY
!insertmacro MUI_PAGE_INSTFILES
!insertmacro MUI_PAGE_FINISH
!insertmacro MUI_UNPAGE_CONFIRM
!insertmacro MUI_UNPAGE_INSTFILES
!insertmacro MUI_LANGUAGE "PortugueseBR"

Section "Orbit"
  SetOutPath "$INSTDIR"
  File /r "${STAGE}\*.*"
  WriteUninstaller "$INSTDIR\Uninstall.exe"
  CreateShortcut "$DESKTOP\Orbit.lnk" "$INSTDIR\Orbit.exe"
  CreateDirectory "$SMPROGRAMS\Orbit"
  CreateShortcut "$SMPROGRAMS\Orbit\Orbit.lnk" "$INSTDIR\Orbit.exe"
  CreateShortcut "$SMPROGRAMS\Orbit\Desinstalar Orbit.lnk" "$INSTDIR\Uninstall.exe"
  WriteRegStr HKCU "${UNINST_KEY}" "DisplayName" "VODKA + Orbit"
  WriteRegStr HKCU "${UNINST_KEY}" "DisplayVersion" "${VERSION}"
  WriteRegStr HKCU "${UNINST_KEY}" "Publisher" "vedovato90"
  WriteRegStr HKCU "${UNINST_KEY}" "DisplayIcon" "$INSTDIR\Orbit.exe"
  WriteRegStr HKCU "${UNINST_KEY}" "UninstallString" '"$INSTDIR\Uninstall.exe"'
  WriteRegDWORD HKCU "${UNINST_KEY}" "NoModify" 1
  WriteRegDWORD HKCU "${UNINST_KEY}" "NoRepair" 1
SectionEnd

Section "Uninstall"
  Delete "$DESKTOP\Orbit.lnk"
  RMDir /r "$SMPROGRAMS\Orbit"
  ; Portable mode keeps config, cache and saves in the install folder: remove only what the installer put there.
  Delete "$INSTDIR\Orbit.exe"
  Delete "$INSTDIR\vodka.exe"
  Delete "$INSTDIR\CHANGELOG.md"
  Delete "$INSTDIR\LEIA-ME.txt"
  Delete "$INSTDIR\LICENSE"
  Delete "$INSTDIR\README.md"
  RMDir /r "$INSTDIR\licenses"
  RMDir /r "$INSTDIR\scripts"
  RMDir /r "$INSTDIR\shader-replace"
  RMDir /r "$INSTDIR\source"
  Delete "$INSTDIR\Uninstall.exe"
  DeleteRegKey HKCU "${UNINST_KEY}"
SectionEnd
