@echo off
rem ============================================================
rem  KINSTALL - R (script do manifesto)
rem
rem  A lib baixa a versao aprovada, confere o SHA-256 e instala.
rem  Rodado pelo kinstall.bat (ja como administrador).
rem  Para testar sozinho: set KINSTALL_LIB=C:\caminho\kinstall-lib.bat ^& set KINSTALL_LAB=202
rem ============================================================
setlocal EnableExtensions

rem Pacotes do CRAN instalados para todos os usuarios (substitui o antigo "Pacotes R.txt").
rem Separe por espaco. Vazio = pula o passo.
set "PACOTES="

call "%KINSTALL_LIB%" :instalar r "/VERYSILENT /SUPPRESSMSGBOXES /NORESTART /SP-"
if errorlevel 1 exit /b %ERRORLEVEL%
if defined KINSTALL_DRY_RUN exit /b 0
if not defined PACOTES exit /b 0

set "RSCRIPT="
for /f "delims=" %%D in ('dir /b /ad /o-n "%ProgramFiles%\R\R-*" 2^>nul') do if not defined RSCRIPT if exist "%ProgramFiles%\R\%%D\bin\Rscript.exe" set "RSCRIPT=%ProgramFiles%\R\%%D\bin\Rscript.exe"
if not defined RSCRIPT (
    echo  [ERRO] Rscript.exe nao encontrado em "%ProgramFiles%\R".
    exit /b 1
)
rem Sai com o numero de pacotes que nao ficaram instalados.
"%RSCRIPT%" -e "p <- strsplit('%PACOTES%', ' +')[[1]]; install.packages(p, lib = .Library, repos = 'https://cloud.r-project.org'); q(status = length(setdiff(p, rownames(installed.packages()))))"
if errorlevel 1 (
    rem O antigo so avisava: um pacote como o xlsx depende do Java e nao deve derrubar o R.
    echo  [AVISO] Alguns pacotes do R nao foram instalados: %PACOTES%
    exit /b 0
)
echo  [OK] R e pacotes instalados: %PACOTES%
exit /b 0
