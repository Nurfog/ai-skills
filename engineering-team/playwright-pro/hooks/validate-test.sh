#!/usr/bin/env bash
# Hook posterior a escritura: valida archivos de prueba de Playwright buscando antipatrones comunes.
# Se ejecuta en silencio — solo muestra advertencias si se encuentran problemas.
# Entrada: JSON en stdin con tool_input.file_path

set -euo pipefail

# Leer la ruta del archivo desde el JSON en stdin
INPUT=$(cat)
FILE_PATH=$(echo "$INPUT" | python3 -c "
import sys, json
try:
    data = json.load(sys.stdin)
    print(data.get('tool_input', {}).get('file_path', ''))
except:
    print('')
" 2>/dev/null || echo "")

# Solo revisar archivos .spec.ts y .spec.js
if [[ ! "$FILE_PATH" =~ \.(spec|test)\.(ts|js|mjs)$ ]]; then
    exit 0
fi

# Comprobar si el archivo existe
if [[ ! -f "$FILE_PATH" ]]; then
    exit 0
fi

WARNINGS=""

# Comprobar waitForTimeout
if grep -n 'waitForTimeout' "$FILE_PATH" >/dev/null 2>&1; then
    LINES=$(grep -n 'waitForTimeout' "$FILE_PATH" | head -3)
    WARNINGS="${WARNINGS}\n⚠️  waitForTimeout() encontrado — usa aserciones web-first en su lugar:\n${LINES}\n"
fi

# Comprobar aserciones que no son web-first
if grep -n 'expect(await ' "$FILE_PATH" >/dev/null 2>&1; then
    LINES=$(grep -n 'expect(await ' "$FILE_PATH" | head -3)
    WARNINGS="${WARNINGS}\n⚠️  Aserción que no es web-first — usa expect(locator) en su lugar:\n${LINES}\n"
fi

# Comprobar URLs localhost codificadas de forma rígida
if grep -n "http://localhost\|https://localhost\|http://127.0.0.1" "$FILE_PATH" >/dev/null 2>&1; then
    LINES=$(grep -n "http://localhost\|https://localhost\|http://127.0.0.1" "$FILE_PATH" | head -3)
    WARNINGS="${WARNINGS}\n⚠️  URL rígida — usa baseURL de la configuración:\n${LINES}\n"
fi

# Comprobar uso de page.$()
if grep -n 'page\.\$(' "$FILE_PATH" >/dev/null 2>&1; then
    LINES=$(grep -n 'page\.\$(' "$FILE_PATH" | head -3)
    WARNINGS="${WARNINGS}\n⚠️  page.\$() está obsoleto — usa page.locator() o getByRole():\n${LINES}\n"
fi

# Mostrar advertencias si se encontraron
if [[ -n "$WARNINGS" ]]; then
    echo -e "\n🎭 Playwright Pro — Validación de Pruebas${WARNINGS}"
fi
