#!/bin/bash
set -e
cd "$(dirname "$0")"

mkdir -p imagenes

echo "📥 Descargando imágenes de Docker Hub..."
docker pull apache/kafka:4.0.0
docker pull postgres:17
docker pull apache/spark:3.5.5
docker pull apache/superset:latest

echo "💾 Guardando imágenes en la carpeta 'imagenes' del pendrive..."

echo "📦 Guardando Kafka..."
docker save apache/kafka:4.0.0 -o imagenes/kafka_4.0.0.tar
echo "📦 Guardando Postgres..."
docker save postgres:17 -o imagenes/postgres_17.tar
echo "📦 Guardando Spark..."
docker save apache/spark:3.5.5 -o imagenes/spark_3.5.5.tar
echo "📦 Guardando Superset..."
docker save apache/superset:latest -o imagenes/superset_latest.tar

echo "✅ Todas las imágenes han sido guardadas en la carpeta 'imagenes'."
