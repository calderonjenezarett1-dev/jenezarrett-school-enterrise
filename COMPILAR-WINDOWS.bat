@echo off
setlocal
cd /d "%~dp0"
title Preparar JENEZARRETT SCHOOL ENTERPRISE PRO
where java >nul 2>nul
if errorlevel 1 (
  echo ERROR: Instale JDK 17 primero.
  pause
  exit /b 1
)
where mvn >nul 2>nul
if errorlevel 1 (
  echo ERROR: Apache Maven no esta instalado o no esta en PATH.
  echo Instale Apache Maven 3.9 o posterior.
  pause
  exit /b 1
)
call mvn clean package
if errorlevel 1 (
  echo La compilacion fallo. Revise los mensajes anteriores.
  pause
  exit /b 1
)
echo Compilacion terminada. Ejecute INICIAR-WINDOWS.bat.
pause
