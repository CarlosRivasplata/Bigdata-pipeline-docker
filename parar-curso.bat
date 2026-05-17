@echo off
cd /d %~dp0
echo Parando infraestructura FastCart...
docker compose down
echo Servicios detenidos.
pause
