Set-Location $PSScriptRoot

Write-Host "🔍 Verificando imágenes locales en el pendrive..." -ForegroundColor Cyan

$images = @(
    "kafka_4.0.0.tar",
    "postgres_17.tar",
    "spark_3.5.5.tar",
    "superset_latest.tar"
)

foreach ($image in $images) {
    $path = Join-Path "imagenes" $image
    if (Test-Path $path) {
        Write-Host "📥 Cargando $image desde el pendrive..."
        docker load -i $path
    }
}

Write-Host "🚀 Iniciando infraestructura FastCart..." -ForegroundColor Cyan
docker compose up -d
Write-Host "✅ Servicios iniciados. Superset: http://localhost:8088 | admin / admin123" -ForegroundColor Green
docker compose ps
