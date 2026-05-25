@echo off
REM
REM Script de Instalación de Codex para la Biblioteca de Skills de Claude (Windows)
REM
REM Instala skills de este repositorio en tu directorio local de skills de Codex.
REM Utiliza copia directa (sin enlaces simbólicos) para compatibilidad con Windows.
REM
REM Uso:
REM   scripts\codex-install.bat [--all | --skill <nombre>]
REM
REM Opciones:
REM   --all             Instalar todos los skills (por defecto)
REM   --skill <nombre>  Instalar un único skill por nombre
REM   --list            Listar skills disponibles
REM   --help            Mostrar este mensaje de ayuda
REM

setlocal enabledelayedexpansion

REM Configuración
set "CODEX_SKILLS_DIR=%USERPROFILE%\.codex\skills"
set "SCRIPT_DIR=%~dp0"
set "REPO_ROOT=%SCRIPT_DIR%.."
set "CODEX_SKILLS_SRC=%REPO_ROOT%\.codex\skills"
set "CODEX_INDEX=%REPO_ROOT%\.codex\skills-index.json"

REM Comprobar ayuda
if "%1"=="--help" goto :show_help
if "%1"=="-h" goto :show_help

REM Comprobar requisitos previos
if not exist "%CODEX_SKILLS_SRC%" (
    echo [ERROR] Directorio de skills de Codex no encontrado: %CODEX_SKILLS_SRC%
    echo [INFO] Ejecuta 'python scripts\sync-codex-skills.py' primero para generar la estructura.
    exit /b 1
)

REM Analizar argumentos
set "MODE=all"
set "TARGET="

:parse_args
if "%1"=="" goto :run_mode
if "%1"=="--all" (
    set "MODE=all"
    shift
    goto :parse_args
)
if "%1"=="--skill" (
    set "MODE=skill"
    set "TARGET=%2"
    shift
    shift
    goto :parse_args
)
if "%1"=="--list" (
    set "MODE=list"
    shift
    goto :parse_args
)
echo [ERROR] Opción desconocida: %1
goto :show_help

:run_mode
echo.
echo ========================================
echo   Skills de Claude - Instalador de Codex
echo   (Versión Windows)
echo ========================================
echo.

if "%MODE%"=="list" goto :list_skills
if "%MODE%"=="skill" goto :install_skill
if "%MODE%"=="all" goto :install_all
goto :end

:list_skills
echo Skills disponibles:
echo.
for /d %%i in ("%CODEX_SKILLS_SRC%\*") do (
    if exist "%%i\SKILL.md" (
        echo   - %%~ni
    )
)
goto :end

:install_skill
if "%TARGET%"=="" (
    echo [ERROR] Nombre de skill requerido
    exit /b 1
)

set "SKILL_SRC=%CODEX_SKILLS_SRC%\%TARGET%"
set "SKILL_DEST=%CODEX_SKILLS_DIR%\%TARGET%"

if not exist "%SKILL_SRC%" (
    echo [ERROR] Skill no encontrado: %TARGET%
    exit /b 1
)

if not exist "%SKILL_SRC%\SKILL.md" (
    echo [ERROR] Skill inválido (sin SKILL.md): %TARGET%
    exit /b 1
)

echo [INFO] Instalando skill: %TARGET%

REM Crear directorio de destino
if not exist "%CODEX_SKILLS_DIR%" mkdir "%CODEX_SKILLS_DIR%"

REM Eliminar existente
if exist "%SKILL_DEST%" rmdir /s /q "%SKILL_DEST%"

REM Copiar skill
xcopy /e /i /q "%SKILL_SRC%" "%SKILL_DEST%"

echo [SUCCESS] Instalado: %TARGET%
goto :end

:install_all
echo [INFO] Instalando todos los skills en: %CODEX_SKILLS_DIR%
echo.

set "INSTALLED=0"
set "FAILED=0"

if not exist "%CODEX_SKILLS_DIR%" mkdir "%CODEX_SKILLS_DIR%"

for /d %%i in ("%CODEX_SKILLS_SRC%\*") do (
    if exist "%%i\SKILL.md" (
        set "SKILL_NAME=%%~ni"
        set "SKILL_DEST=%CODEX_SKILLS_DIR%\%%~ni"

        echo [INFO] Instalando: %%~ni

        if exist "!SKILL_DEST!" rmdir /s /q "!SKILL_DEST!"

        xcopy /e /i /q "%%i" "!SKILL_DEST!" >nul

        if errorlevel 1 (
            echo [ERROR] Error al instalar: %%~ni
            set /a FAILED+=1
        ) else (
            set /a INSTALLED+=1
        )
    )
)

echo.
echo [INFO] Instalación completada: !INSTALLED! instalados, !FAILED! fallidos
echo.
echo [SUCCESS] Skills instalados en: %CODEX_SKILLS_DIR%
goto :end

:show_help
echo.
echo Script de Instalación de Codex para la Biblioteca de Skills de Claude (Windows)
echo.
echo Uso:
echo   scripts\codex-install.bat [--all ^| --skill ^<nombre^>]
echo.
echo Opciones:
echo   --all             Instalar todos los skills (por defecto)
echo   --skill ^<nombre^>  Instalar un único skill por nombre
echo   --list            Listar skills disponibles
echo   --help            Mostrar este mensaje de ayuda
echo.
echo Ejemplos:
echo   scripts\codex-install.bat
echo   scripts\codex-install.bat --skill content-creator
echo   scripts\codex-install.bat --list
goto :end

:end
endlocal
