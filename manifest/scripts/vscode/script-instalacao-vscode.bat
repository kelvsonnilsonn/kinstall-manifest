@echo off
rem ============================================================
rem  KINSTALL - Visual Studio Code (script do manifesto)
rem
rem  A lib baixa a versao aprovada, confere o SHA-256 e instala.
rem  Rodado pelo kinstall.bat (ja como administrador).
rem  Para testar sozinho: set KINSTALL_LIB=C:\caminho\kinstall-lib.bat ^& set KINSTALL_LAB=202
rem ============================================================
setlocal EnableExtensions

call "%KINSTALL_LIB%" :instalar vscode "/VERYSILENT /NORESTART /MERGETASKS=desktopicon /NORUN"
if errorlevel 1 exit /b %ERRORLEVEL%
if defined KINSTALL_DRY_RUN exit /b 0

rem extensao que falha so avisa: o editor ja esta instalado
set "CODE=%ProgramFiles%\Microsoft VS Code\bin\code.cmd"
for %%E in (ms-vscode.cpptools-extension-pack ms-vscode.cpp-devtools danielpinto8zz6.c-cpp-compile-run) do (
    call "%CODE%" --install-extension %%E --force
    if errorlevel 1 (echo  [AVISO] Falha ao instalar a extensao %%E) else (echo  [OK] Extensao %%E)
)
exit /b 0
