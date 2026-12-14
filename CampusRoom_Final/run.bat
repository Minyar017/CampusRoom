@echo off
cd /d "%~dp0"
where mvn >nul 2>nul
if errorlevel 1 (
  echo Maven est introuvable. Installez Maven et ajoutez-le au PATH.
  pause
  exit /b 1
)
mvn clean compile exec:java
pause
