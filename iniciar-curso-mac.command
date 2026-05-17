#!/bin/bash
set -e
cd "$(dirname "$0")"

echo "🔍 Verificando imágenes locales en el pendrive..."

if [ -f "imagenes/kafka_4.0.0.tar" ]; then
    echo "📥 Cargando Kafka desde el pendrive..."
    docker load -i imagenes/kafka_4.0.0.tar
fi

if [ -f "imagenes/postgres_17.tar" ]; then
    echo "📥 Cargando Postgres desde el pendrive..."
    docker load -i imagenes/postgres_17.tar
fi

if [ -f "imagenes/spark_3.5.5.tar" ]; then
    echo "📥 Cargando Spark desde el pendrive..."
    docker load -i imagenes/spark_3.5.5.tar
fi

if [ -f "imagenes/superset_latest.tar" ]; then
    echo "📥 Cargando Superset desde el pendrive..."
    docker load -i imagenes/superset_latest.tar
fi

echo "🚀 Iniciando infraestructura FastCart..."
docker compose up -d

echo "✅ Servicios iniciados. Superset: http://localhost:8088 | admin / admin123"
docker compose ps
