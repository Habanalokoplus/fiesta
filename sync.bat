@echo off
setlocal enabledelayedexpansion

cd /d "%~dp0"

echo ===============================================
echo   Iniciando despliegue automatico
echo ===============================================
echo.

if not exist "version.txt" (
    echo [ERROR] No se encontro el fichero version.txt en esta carpeta.
    pause
    exit /b 1
)

set /p VERSION=<version.txt
if "!VERSION!"=="" (
    echo [ERROR] El fichero version.txt esta vacio.
    pause
    exit /b 1
)

echo Version detectada: !VERSION!
echo.

set /p COMPILAR="¿Quieres compilar esta version en Codemagic? (S/N): "
if /i "!COMPILAR!"=="S" (
    set "COMMIT_MSG=v!VERSION!"
    echo Se disparara el build en Codemagic tras el push.
) else (
    set "COMMIT_MSG=v!VERSION! [skip ci]"
    echo Se subira el codigo pero NO se compilara ^(skip ci^).
)
echo.

git add .
if errorlevel 1 (
    echo [ERROR] Fallo al ejecutar git add .
    pause
    exit /b 1
)

git commit -m "!COMMIT_MSG!"
git push origin main
if errorlevel 1 (
    echo [ERROR] Fallo al ejecutar git push origin main
    pause
    exit /b 1
)

echo.
echo ===============================================
echo   Despliegue completado (v!VERSION!)
echo ===============================================
pause
