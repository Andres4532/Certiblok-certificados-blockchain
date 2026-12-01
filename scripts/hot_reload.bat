@echo off
REM Ejecuta la app Flutter web y envia un hot reload
cd /d "%~dp0.."
echo Enviando comando de hot reload...
echo r | flutter run -d web-server --web-port 8081
