#!/bin/bash
# Agente de Mejora Continua — Hook de Captura de Errores
# Se dispara en PostToolUse (Bash) para detectar fallos de comandos.
# Cero salida en caso de éxito — solo captura cuando se detectan errores.
#
# Cuando se instala a través de `/plugin install self-improving-agent@claude-code-skills`
# este hook se registra automáticamente desde el hooks.json del plugin. No
# se requiere configuración manual.
#
# Si necesitas configurarlo manualmente, usa ${CLAUDE_PLUGIN_ROOT} — una ruta relativa
# como ./hooks/error-capture.sh se resuelve contra tu directorio de trabajo actual,
# no la raíz del plugin, y fallará silenciosamente en cada sesión iniciada fuera
# del directorio de instalación del plugin.
#
#   .claude/settings.json:
#   {
#     "hooks": {
#       "PostToolUse": [{
#         "matcher": "Bash",
#         "hooks": [{
#           "type": "command",
#           "command": "${CLAUDE_PLUGIN_ROOT}/hooks/error-capture.sh"
#         }]
#       }]
#     }
#   }

set -e

OUTPUT="${CLAUDE_TOOL_OUTPUT:-}"

# Salir silenciosamente si no hay salida o está vacía
[ -z "$OUTPUT" ] && exit 0

# Patrones de error — ordenados por especificidad
ERROR_PATTERNS=(
    "error:"
    "Error:"
    "ERROR:"
    "FATAL:"
    "fatal:"
    "FAILED"
    "failed"
    "command not found"
    "No such file or directory"
    "Permission denied"
    "Module not found"
    "ModuleNotFoundError"
    "ImportError"
    "SyntaxError"
    "TypeError"
    "ReferenceError"
    "Cannot find module"
    "ENOENT"
    "EACCES"
    "ECONNREFUSED"
    "ETIMEDOUT"
    "npm ERR!"
    "pnpm ERR!"
    "Traceback (most recent call last)"
    "panic:"
    "segmentation fault"
    "core dumped"
    "exit code"
    "non-zero exit"
    "Build failed"
    "Compilation failed"
    "Test failed"
)

# Exclusiones de falsos positivos — no disparar con estos
EXCLUSIONS=(
    "error-capture"       # No disparar sobre nosotros mismos
    "error_handler"       # Código que maneja errores
    "errorHandler"
    "error.log"           # Referencias a archivos de registro
    "console.error"       # Código que registra errores
    "catch (error"        # Código de manejo de errores
    "catch (err"
    ".error("             # Llamadas a registradores
    "no error"            # Ausencia de error
    "without error"
    "error-free"
)

# Comprobar exclusiones primero
for excl in "${EXCLUSIONS[@]}"; do
    if [[ "$OUTPUT" == *"$excl"* ]]; then
        exit 0
    fi
done

# Comprobar patrones de error
contains_error=false
matched_pattern=""
for pattern in "${ERROR_PATTERNS[@]}"; do
    if [[ "$OUTPUT" == *"$pattern"* ]]; then
        contains_error=true
        matched_pattern="$pattern"
        break
    fi
done

# Salir silenciosamente si no hay error
[ "$contains_error" = false ] && exit 0

# Extraer contexto de error relevante (primeras 5 líneas que contienen el patrón)
error_context=$(echo "$OUTPUT" | grep -i -m 5 "$matched_pattern" | head -5)

# Mostrar un recordatorio conciso — ~40 tokens
cat << EOF
<error-detected>
Error de comando detectado (patrón: "$matched_pattern").
Si esto fue inesperado o requirió investigación para solucionarse, guarda la solución:
  /si:remember "explicación de qué salió mal y la solución"
O si este es un patrón conocido, revisa: /si:review
Contexto: $(echo "$error_context" | head -2 | tr '\n' ' ' | cut -c1-200)
</error-detected>
EOF
