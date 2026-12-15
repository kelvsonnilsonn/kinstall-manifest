@echo off
rem ============================================================
rem  KINSTALL - Python e OpenCV (script do manifesto)
rem
rem  A lib baixa a versao aprovada, confere o SHA-256 e instala.
rem  Rodado pelo kinstall.bat (ja como administrador).
rem  Para testar sozinho: set KINSTALL_LIB=C:\caminho\kinstall-lib.bat ^& set KINSTALL_LAB=202
rem ============================================================
setlocal EnableExtensions

rem Bibliotecas instaladas pelo pip depois do Python (substitui o antigo bibliotecas.txt).
set "BIBLIOTECAS=numpy opencv-python"

call "%KINSTALL_LIB%" :instalar python "/quiet InstallAllUsers=1 PrependPath=1 Include_pip=1 Include_test=0"
if errorlevel 1 exit /b %ERRORLEVEL%
if defined KINSTALL_DRY_RUN exit /b 0

set "PY="
for /d %%D in ("%ProgramFiles%\Python3*") do if exist "%%~fD\python.exe" set "PY=%%~fD\python.exe"
if not defined PY (
    echo  [ERRO] python.exe nao encontrado em "%ProgramFiles%".
    exit /b 1
)
"%PY%" -m pip install --upgrade pip
if errorlevel 1 (
    echo  [ERRO] Falha ao atualizar o pip.
    exit /b 1
)
"%PY%" -m pip install %BIBLIOTECAS%
if errorlevel 1 (
    echo  [ERRO] Falha ao instalar: %BIBLIOTECAS%
    exit /b 1
)
echo  [OK] Python e bibliotecas instalados: %BIBLIOTECAS%
exit /b 0
