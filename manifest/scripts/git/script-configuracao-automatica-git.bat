@echo off
setlocal EnableExtensions
title Git e Github - Instalador

:: ============================================================
:: DEVELOPMENT ENVIRONMENT SETUP
:: Git & Github Installer
::
:: Author:      Kelvson Nilson
:: Copyright:   (c) 2026 Kelvson Nilson
:: Repository:  github.com/kelvsonnilsonn
::
:: This script is part of the Development Environment Setup
:: project developed by Kelvson Nilson.
:: ============================================================

:: ============================================================
:: CONFIGURACAO
:: ============================================================

set "BASE_DIR=%~dp0"
set "GIT_INSTALLER="
set "GIT_DESKTOP_INSTALLER="
set "GIT_EXE=%ProgramFiles%\Git\bin\git.exe"

:: ============================================================
:: CORES
:: ============================================================

color 0B

:: ============================================================
:: SOLICITACAO DE ELEVACAO
:: ============================================================

net session >nul 2>&1

if errorlevel 1 (
    cls
    echo.
    echo  +------------------------------------------------------------+
    echo  ^|                                                            ^|
    echo  ^|           G I T   E   G I T H U B   D E S K T O P          ^|
    echo  ^|                                                            ^|
    echo  ^|                  INSTALADOR AUTOMATIZADO                   ^|
    echo  ^|                                                            ^|
    echo  +------------------------------------------------------------+
    echo.
    echo  [!] Privilegios de administrador necessarios.
    echo.
    echo      	    Solicitando elevacao...
    echo.

    powershell -Command "Start-Process '%~f0' -Verb RunAs -WorkingDirectory '%~dp0'"

    exit /b
)


:: ============================================================
:: INICIO
:: ============================================================

cls

echo.
echo  +------------------------------------------------------------+
echo  ^|                                                            ^|
echo  ^|              DEVELOPMENT ENVIRONMENT SETUP                 ^|
echo  ^|                                                            ^|
echo  ^|                   Git 2.52.0 e Github                      ^|
echo  ^|                                                            ^|
echo  +------------------------------------------------------------+
echo.
echo  [INFO] Preparando instalacao...
echo.

timeout /t 1 /nobreak >nul

:: ============================================================
:: VERIFICACAO
:: ============================================================

echo  ------------------------------------------------------------
echo   [1/4] VERIFICANDO INSTALADORES
echo  ------------------------------------------------------------
echo.

echo  [INFO] Procurando instaladores Git e Github
echo.

:: Procura o instalador mais recente do Git 64-bit
if exist "%BASE_DIR%git\Git-*-64-bit.exe" (
    for /f "delims=" %%F in ('dir /b /a-d /o-n "%BASE_DIR%git\Git-*-64-bit.exe" 2^>nul') do (
        if not defined GIT_INSTALLER set "GIT_INSTALLER=%BASE_DIR%git\%%F"
    )
)

:: Procura alternativa para instaladores do Git com outro padrao de nome
if not defined GIT_INSTALLER (
    if exist "%BASE_DIR%git\Git-*.exe" (
        for /f "delims=" %%F in ('dir /b /a-d /o-n "%BASE_DIR%git\Git-*.exe" 2^>nul') do (
            if not defined GIT_INSTALLER set "GIT_INSTALLER=%BASE_DIR%git\%%F"
        )
    )
)

:: Procura o instalador do GitHub Desktop (MSI tem prioridade: instala para todos os usuarios)
for /f "delims=" %%F in ('dir /b /a-d /o-n "%BASE_DIR%git\GitHubDesktop*.msi" 2^>nul') do if not defined GIT_DESKTOP_INSTALLER set "GIT_DESKTOP_INSTALLER=%BASE_DIR%git\%%F"
for /f "delims=" %%F in ('dir /b /a-d /o-n "%BASE_DIR%git\GitHubDesktop*.exe" 2^>nul') do if not defined GIT_DESKTOP_INSTALLER set "GIT_DESKTOP_INSTALLER=%BASE_DIR%git\%%F"

if not defined GIT_INSTALLER (
    color 0C
    echo  [ERRO] Instalador do Git nao encontrado em:
    echo  "%BASE_DIR%git"
    timeout /t 5 /nobreak >nul
    exit /b 1
)

echo  [OK] Git: "%GIT_INSTALLER%"
if defined GIT_DESKTOP_INSTALLER (
    echo  [OK] GitHub Desktop: "%GIT_DESKTOP_INSTALLER%"
) else (
    echo  [AVISO] Instalador do GitHub Desktop nao encontrado. Essa etapa sera ignorada.
)
echo.

:: ============================================================
:: INSTALACAO
:: ============================================================

echo  ------------------------------------------------------------
echo   [2/4] INSTALANDO GIT
echo  ------------------------------------------------------------
echo.
echo  [INFO] A instalacao sera executada em segundo plano.
echo  [INFO] O Git sera instalado para todos os usuarios.
echo.
echo  [INFO] Componentes:
echo 	    - Componentes padrao do instalador, exceto por um:
echo                    - Windows como default console escolhido ao inves do Mintty
echo.
echo  [INFO] Instalando...
echo.

start /wait "" "%GIT_INSTALLER%" /VERYSILENT /NORESTART /NOCANCEL /SP- /o:BashTerminalOption=ConHost

if errorlevel 1 (
    color 0C
    echo.
    echo  [ERRO] Falha durante a instalacao do Git.
    echo.
    echo  Codigo de retorno: %errorlevel%
    echo.
    echo  ------------------------------------------------------------
    exit /b 1
)

echo  [OK] A instalacao do Git foi concluida com sucesso.
echo.

echo  ------------------------------------------------------------
echo   [3/4] CONFIGURANDO GIT
echo  ------------------------------------------------------------
echo.
echo  [INFO] Desativando o armazenamento permanente de credenciais.
echo.

if not exist "%GIT_EXE%" (
    echo [ERRO] git.exe nao encontrado no caminho esperado. Pulando configuracao de credenciais.
) else (
    "%GIT_EXE%" config --system --unset-all credential.helper >nul 2>&1
    "%GIT_EXE%" config --system credential.helper "" >nul 2>&1

    echo  [OK] Armazenamento permanente de credenciais desativado.
    echo.
)

echo.
echo ========================================

echo  ------------------------------------------------------------
echo   [4/4] INSTALANDO GITHUB DESKTOP
echo  ------------------------------------------------------------
echo  [INFO] MSI: instalado para todos os usuarios.
echo  [INFO] EXE: instalado apenas no perfil do administrador que executou o script.
echo.

if not defined GIT_DESKTOP_INSTALLER (
    echo  [AVISO] GitHub Desktop ignorado: instalador nao encontrado.
    echo.
    goto :GITHUB_DONE
)

echo  [INFO] Instalando...
echo.

if /i "%GIT_DESKTOP_INSTALLER:~-4%"==".msi" (
    start /wait "" msiexec /i "%GIT_DESKTOP_INSTALLER%" /qn /norestart ALLUSERS=1
) else (
    start /wait "" "%GIT_DESKTOP_INSTALLER%" --silent
)

set "GITHUB_RC=%ERRORLEVEL%"
if "%GITHUB_RC%"=="1641" set "GITHUB_RC=0"

if not "%GITHUB_RC%"=="0" if not "%GITHUB_RC%"=="3010" (
    color 0C
    echo.
    echo  [ERRO] Falha durante a instalacao do GitHub Desktop.
    echo.
    echo  Codigo de retorno: %GITHUB_RC%
    echo.
    echo  ------------------------------------------------------------
    exit /b 1
)

echo.
echo  [OK] GitHub Desktop configurado com sucesso.
echo.

:GITHUB_DONE

:: ============================================================
:: FINALIZACAO
:: ============================================================

echo.
echo  ------------------------------------------------------------
echo   FINALIZANDO
echo  ------------------------------------------------------------
echo.

timeout /t 1 /nobreak >nul

color 0A

echo.
echo  +------------------------------------------------------------+
echo  ^|                                                            ^|
echo  ^|                   INSTALACAO CONCLUIDA!                    ^|
echo  ^|                                                            ^|
echo  +------------------------------------------------------------+
echo.
echo  ============================================================
echo.
echo  [OK] GIT e GITHUB instalados com sucessos.
echo.
echo  [OK] Instalacao do Git para todos os usuarios.
echo  [OK] Configuracao de armazenamento permanente desativado.
echo.
echo  ============================================================
echo.
echo              DEVELOPMENT ENVIRONMENT SETUP
echo                   by Kelvson Nilson
echo 	       (c) 2026 Kelvson Nilson
echo.

timeout /t 5 /nobreak >nul
exit /b 0
