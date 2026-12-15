@echo off
rem ============================================================
rem  KINSTALL - MinGW (script do manifesto)
rem
rem  A lib baixa a versao aprovada, confere o SHA-256 e instala.
rem  Rodado pelo kinstall.bat (ja como administrador).
rem  Para testar sozinho: set KINSTALL_LIB=C:\caminho\kinstall-lib.bat ^& set KINSTALL_LAB=202
rem ============================================================
setlocal EnableExtensions

call "%KINSTALL_LIB%" :baixar mingw
if errorlevel 1 exit /b %ERRORLEVEL%
if defined KINSTALL_DRY_RUN exit /b 0

set "MINGW_DIR=C:\MinGW"
powershell -NoProfile -ExecutionPolicy Bypass -Command "Expand-Archive -LiteralPath '%KINSTALL_ARQUIVO%' -DestinationPath '%MINGW_DIR%' -Force"
if errorlevel 1 (
    echo  [ERRO] Nao consegui extrair o mingw-get.
    exit /b 1
)
"%MINGW_DIR%\bin\mingw-get.exe" update
if errorlevel 1 exit /b 1
"%MINGW_DIR%\bin\mingw-get.exe" install mingw32-base mingw32-gcc-g++ msys-base
if errorlevel 1 exit /b 1

powershell -NoProfile -ExecutionPolicy Bypass -Command "$m=[Environment]::GetEnvironmentVariable('Path','Machine'); $e=@($m -split ';' | Where-Object { $_ -ne '' }); foreach ($p in 'C:\MinGW\bin','C:\MinGW\msys\1.0\bin') { if ($e -notcontains $p) { $e += $p } }; [Environment]::SetEnvironmentVariable('Path', ($e -join ';'), 'Machine')"
if errorlevel 1 (
    echo  [ERRO] Nao consegui ajustar o PATH do sistema.
    exit /b 1
)
if not exist "%MINGW_DIR%\bin\gcc.exe" (
    echo  [ERRO] gcc.exe nao encontrado depois da instalacao.
    exit /b 1
)
echo  [OK] MinGW instalado.
exit /b 0
