@echo off
rem ============================================================
rem  KINSTALL - Visual Studio (script do manifesto)
rem
rem  A lib baixa a versao aprovada, confere o SHA-256 e instala.
rem  Rodado pelo kinstall.bat (ja como administrador).
rem  Para testar sozinho: set KINSTALL_LIB=C:\caminho\kinstall-lib.bat ^& set KINSTALL_LAB=202
rem ============================================================
setlocal EnableExtensions

call "%KINSTALL_LIB%" :instalar vs "--add Microsoft.VisualStudio.Workload.NetWeb --add Microsoft.VisualStudio.Workload.Azure --add Microsoft.VisualStudio.Workload.Python --add Microsoft.VisualStudio.Workload.Node --add Microsoft.VisualStudio.Workload.NetCrossPlat --add Microsoft.VisualStudio.Workload.ManagedDesktop --add Microsoft.VisualStudio.Workload.NativeDesktop --add Microsoft.VisualStudio.Workload.Universal --includeRecommended --quiet --norestart --wait"
if errorlevel 1 exit /b %ERRORLEVEL%
exit /b 0
