#!/bin/bash
set -e
cd "$(dirname "$0")"
echo "🛑 Parando infraestructura FastCart..."
docker compose down
echo "✅ Servicios detenidos. Los datos persisten en volúmenes Docker."
