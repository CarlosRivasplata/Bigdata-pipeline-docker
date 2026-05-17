@echo off
cd /d %~dp0
echo Ruta actual: %cd%
docker --version
python --version
docker compose config >nul
if %errorlevel% neq 0 (
  echo ERROR: docker-compose.yml no es valido o Docker no esta disponible.
) else (
  echo Proyecto listo para ejecutarse.
)
pause
