@echo off
rem ============================================================
rem  KINSTALL - DWSIM (script do manifesto)
rem
rem  A lib baixa a versao aprovada, confere o SHA-256 e instala.
rem  Rodado pelo kinstall.bat (ja como administrador).
rem  Para testar sozinho: set KINSTALL_LIB=C:\caminho\kinstall-lib.bat ^& set KINSTALL_LAB=202
rem ============================================================
setlocal EnableExtensions

call "%KINSTALL_LIB%" :baixar dwsim
if errorlevel 1 exit /b %ERRORLEVEL%
if defined KINSTALL_DRY_RUN exit /b 0

rem o tipo do instalador (Inno Setup, install4j ou NSIS) define a chave silenciosa
powershell -NoProfile -Command "$f=[IO.File]::OpenRead('%KINSTALL_ARQUIVO%'); $b=New-Object byte[] 4194304; $n=$f.Read($b,0,$b.Length); $f.Close(); $t=[Text.Encoding]::GetEncoding(28591).GetString($b,0,$n); if($t.Contains('Inno Setup')){exit 10}elseif($t.Contains('install4j')){exit 11}elseif($t.Contains('Nullsoft')){exit 12}else{exit 0}"
set "TIPO=%ERRORLEVEL%"
set "CHAVES=/VERYSILENT /SUPPRESSMSGBOXES /NORESTART /SP-"
if "%TIPO%"=="11" set "CHAVES=-q"
if "%TIPO%"=="12" set "CHAVES=/S"
start /wait "" "%KINSTALL_ARQUIVO%" %CHAVES%
set "RC=%ERRORLEVEL%"
if "%RC%"=="3010" set "RC=0"
if "%RC%"=="1641" set "RC=0"
if not "%RC%"=="0" echo  [ERRO] O instalador do DWSIM retornou %RC%.
exit /b %RC%
