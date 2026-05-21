#!/usr/bin/env bash
set -e

NOME="$1"
TEMPLATE="${2:-vanilla}"

if [ -z "$NOME" ]; then
  echo ""
  echo "❌ Informe o nome da aula!"
  echo "Uso: nova-aula <nome> [template]"
  echo "Templates: vanilla | vanilla-ts | react | react-ts | vue | vue-ts"
  echo ""
  exit 1
fi

if [ -d "/workspace/$NOME" ]; then
  echo ""
  echo "⚠️ A pasta /workspace/$NOME já existe!"
  exit 1
fi

# Conta quantas pastas já existem para definir a próxima porta
TOTAL=$(find /workspace -maxdepth 1 -mindepth 1 -type d 2>/dev/null | wc -l)
PORTA=$((5173 + TOTAL))

echo ""
echo "🚀 Criando projeto Vite: $NOME (template: $TEMPLATE) na porta $PORTA"
echo ""

cd /workspace
npm create vite@latest "$NOME" -- --template "$TEMPLATE"
cd "/workspace/$NOME"

npm install

# Ajusta package.json para rodar na porta correta e com --host
node -e "
const fs = require('fs');
const pkg = JSON.parse(fs.readFileSync('package.json', 'utf8'));
pkg.scripts.dev = 'vite --host 0.0.0.0 --port $PORTA';
fs.writeFileSync('package.json', JSON.stringify(pkg, null, 2));
console.log('✅ package.json ajustado');
"

# Cria vite.config.js (ou .ts) com as configurações adequadas
if [ -f "vite.config.ts" ]; then
  cat > vite.config.ts << EOF
import { defineConfig } from 'vite';
export default defineConfig({
  server: {
    host: '0.0.0.0',
    port: $PORTA,
    strictPort: true,
    watch: { usePolling: true, interval: 300 },
  },
});
EOF
else
  cat > vite.config.js << EOF
import { defineConfig } from 'vite';
export default defineConfig({
  server: {
    host: '0.0.0.0',
    port: $PORTA,
    strictPort: true,
    watch: { usePolling: true, interval: 300 },
  },
});
EOF
fi

echo ""
echo "✅ Projeto criado com sucesso!"
echo "📂 Pasta: /workspace/$NOME"
echo "🌐 URL: http://localhost:$PORTA"
echo ""
echo "Para rodar:"
echo "  cd $NOME && npm run dev"
echo ""