@echo off
setlocal
cd /d "%~dp0"
title JENEZARRETT SCHOOL ENTERPRISE PRO
where java >nul 2>nul
if errorlevel 1 (
  echo Java no esta instalado o no esta en PATH. Instale JDK 17.
  pause
  exit /b 1
)
if not exist "target\school-enterprise-1.0.0.jar" (
  echo No se encontro el programa compilado.
  echo Primero ejecute COMPILAR-WINDOWS.bat.
  pause
  exit /b 1
)
start "" http://localhost:8080
java -jar "target\school-enterprise-1.0.0.jar"
pause
