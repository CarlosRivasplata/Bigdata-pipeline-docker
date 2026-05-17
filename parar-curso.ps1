Set-Location $PSScriptRoot
Write-Host "🛑 Parando infraestructura FastCart..."
docker compose down
Write-Host "✅ Servicios detenidos."
