@echo off
REM Ejecuta la app Flutter en modo web-server (puerto 8081) desde la raiz del proyecto
cd /d "%~dp0.."
echo Iniciando servidor Flutter en puerto 8081...
flutter run -d web-server --web-port 8081
pause
