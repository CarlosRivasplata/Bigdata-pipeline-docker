Set-Location $PSScriptRoot
Write-Host "📁 Ruta actual: $(Get-Location)"
docker --version
python --version
docker compose config | Out-Null
Write-Host "✅ Proyecto listo para ejecutarse."
