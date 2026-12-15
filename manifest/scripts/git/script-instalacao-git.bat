@echo off
rem ============================================================
rem  KINSTALL - Git for Windows (script do manifesto)
rem
rem  Instala a versao aprovada do git (a lib baixa e confere o SHA-256)
rem  e desliga o armazenamento permanente de credenciais.
rem  Rodado pelo kinstall.bat (ja como administrador).
rem  Para testar sozinho: set KINSTALL_LIB=C:\caminho\kinstall-lib.bat
rem ============================================================
setlocal EnableExtensions

call "%KINSTALL_LIB%" :instalar git "/VERYSILENT /NORESTART /NOCANCEL /SP- /o:BashTerminalOption=ConHost"
if errorlevel 1 exit /b %ERRORLEVEL%
if defined KINSTALL_DRY_RUN exit /b 0

set "GIT_EXE=%ProgramFiles%\Git\bin\git.exe"
if not exist "%GIT_EXE%" (
    echo  [ERRO] git.exe nao encontrado em "%GIT_EXE%".
    exit /b 1
)
"%GIT_EXE%" config --system --unset-all credential.helper >nul 2>&1
"%GIT_EXE%" config --system credential.helper ""
if errorlevel 1 (
    echo  [ERRO] Nao consegui desligar o credential.helper.
    exit /b 1
)
echo  [OK] Credenciais permanentes desativadas.
exit /b 0
