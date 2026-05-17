@echo off
cd /d %~dp0
echo Iniciando infraestructura FastCart...
docker compose up -d
echo Servicios iniciados. Superset: http://localhost:8088  admin/admin123
docker compose ps
pause
