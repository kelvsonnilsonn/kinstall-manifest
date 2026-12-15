@echo off
rem ============================================================
rem  KINSTALL - OpenJDK (script do manifesto)
rem
rem  A lib baixa a versao aprovada, confere o SHA-256 e instala.
rem  Rodado pelo kinstall.bat (ja como administrador).
rem  Para testar sozinho: set KINSTALL_LIB=C:\caminho\kinstall-lib.bat ^& set KINSTALL_LAB=202
rem ============================================================
setlocal EnableExtensions

call "%KINSTALL_LIB%" :instalar openjdk "ALLUSERS=1 ADDLOCAL=FeatureMain,FeatureEnvironment,FeatureJarFileRunWith,FeatureJavaHome,FeatureOracleJavaSoft"
if errorlevel 1 exit /b %ERRORLEVEL%
exit /b 0
