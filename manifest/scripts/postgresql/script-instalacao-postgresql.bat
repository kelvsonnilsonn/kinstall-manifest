@echo off
rem ============================================================
rem  KINSTALL - PostgreSQL (script do manifesto)
rem
rem  A senha do administrador do banco NAO fica aqui: o kinstall.bat a le de
rem  senha-db.txt (primeira linha), ao lado dele no servidor, fora do repositorio,
rem  e a entrega em KINSTALL_DB_ADMIN.
rem ============================================================
setlocal EnableExtensions

if not defined KINSTALL_DB_ADMIN (
    echo  [ERRO] Senha do banco nao definida: crie senha-db.txt ao lado do kinstall.bat.
    exit /b 1
)
rem so letras, numeros, ponto, _ e - entram no comando
set KINSTALL_DB_ADMIN | findstr /r /x "KINSTALL_DB_ADMIN=[A-Za-z0-9_.-][A-Za-z0-9_.-]*" >nul
if errorlevel 1 (
    echo  [ERRO] A senha do banco so pode ter letras, numeros, ponto, _ e -.
    exit /b 1
)

call "%KINSTALL_LIB%" :instalar postgresql "--mode unattended --unattendedmodeui none --superpassword %KINSTALL_DB_ADMIN% --serverport 5432"
exit /b %ERRORLEVEL%
