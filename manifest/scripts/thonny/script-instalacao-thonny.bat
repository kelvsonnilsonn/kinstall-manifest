@echo off
rem ============================================================
rem  KINSTALL - Thonny (script do manifesto)
rem
rem  A lib baixa a versao aprovada, confere o SHA-256 e instala.
rem  Rodado pelo kinstall.bat (ja como administrador).
rem  Para testar sozinho: set KINSTALL_LIB=C:\caminho\kinstall-lib.bat ^& set KINSTALL_LAB=202
rem ============================================================
setlocal EnableExtensions

call "%KINSTALL_LIB%" :instalar thonny "/VERYSILENT /SUPPRESSMSGBOXES /NORESTART /SP- /ALLUSERS"
if errorlevel 1 exit /b %ERRORLEVEL%
exit /b 0
