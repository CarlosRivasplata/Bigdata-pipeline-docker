#!/bin/bash
set -e
cd "$(dirname "$0")"

# Configuración de ruta para el entorno virtual (fuera del pendrive para evitar archivos ._)
VENV_PATH="/tmp/venv_proyecto_kafka"

export LANG=en_US.UTF-8
export LC_ALL=en_US.UTF-8

echo "🧹 Limpiando metadatos y entornos locales en el pendrive..."
# Borrar el .venv local si existe para evitar conflictos y ahorrar espacio
if [ -d ".venv" ]; then
  echo "🗑️ Eliminando .venv local del pendrive para evitar errores de metadatos..."
  rm -rf .venv
fi

dot_clean -m .
find . -name "._*" -delete 2>/dev/null || true

if [ ! -d "$VENV_PATH" ]; then
  echo "📦 Creando entorno virtual en $VENV_PATH (más rápido y sin errores)..."
  python3 -m venv "$VENV_PATH"
fi

echo "🔌 Activando entorno..."
source "$VENV_PATH/bin/activate"

echo "📚 Instalando dependencias..."
pip install -r requirements.txt --quiet

echo "🚀 Iniciando Productor..."
python producer.py
