#!/bin/bash
set -e
cd "$(dirname "$0")"
echo "📁 Ruta actual: $(pwd)"
echo "🐳 Docker: $(docker --version)"
echo "🐍 Python: $(python3 --version)"
docker compose config >/dev/null
echo "✅ docker-compose.yml válido. Proyecto listo para ejecutarse."
