Write-Host "📥 Descargando imágenes de Docker Hub..." -ForegroundColor Cyan
docker pull apache/kafka:4.0.0
docker pull postgres:17
docker pull apache/spark:3.5.5
docker pull apache/superset:latest

if (!(Test-Path -Path "imagenes")) {
    New-Item -ItemType Directory -Path "imagenes"
}

Write-Host "💾 Guardando imágenes en la carpeta 'imagenes' del pendrive..." -ForegroundColor Cyan

Write-Host "📦 Guardando Kafka..."
docker save apache/kafka:4.0.0 -o imagenes/kafka_4.0.0.tar
Write-Host "📦 Guardando Postgres..."
docker save postgres:17 -o imagenes/postgres_17.tar
Write-Host "📦 Guardando Spark..."
docker save apache/spark:3.5.5 -o imagenes/spark_3.5.5.tar
Write-Host "📦 Guardando Superset..."
docker save apache/superset:latest -o imagenes/superset_latest.tar

Write-Host "✅ Todas las imágenes han sido guardadas en la carpeta 'imagenes'." -ForegroundColor Green
