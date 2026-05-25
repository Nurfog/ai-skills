#!/usr/bin/env bash
# Hook de inicio de sesión: detecta si el proyecto usa Playwright.
# Muestra pista de contexto para Claude si existe playwright.config.

set -euo pipefail

# Comprobar configuración de Playwright en directorio actual o ubicaciones comunes
PW_CONFIG=""
for config in playwright.config.ts playwright.config.js playwright.config.mjs; do
    if [[ -f "$config" ]]; then
        PW_CONFIG="$config"
        break
    fi
done

if [[ -z "$PW_CONFIG" ]]; then
    exit 0
fi

# Contar archivos de prueba existentes
TEST_COUNT=$(find . -name "*.spec.ts" -o -name "*.spec.js" -o -name "*.test.ts" -o -name "*.test.js" 2>/dev/null | grep -v node_modules | wc -l | tr -d ' ')

echo "🎭 Playwright detectado ($PW_CONFIG) — $TEST_COUNT archivos de prueba encontrados. Usa comandos /pw: para flujos de prueba."
