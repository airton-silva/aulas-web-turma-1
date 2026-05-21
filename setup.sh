#!/usr/bin/env bash
set -e
echo "🔧 Configurando ambiente..."
CURRENT_UID=$(id -u)
CURRENT_GID=$(id -g)
cat > .env << EOF
HOST_UID=${CURRENT_UID}
HOST_GID=${CURRENT_GID}
EOF
mkdir -p aulas
echo "✅ Pronto! Rode: docker compose up -d --build"