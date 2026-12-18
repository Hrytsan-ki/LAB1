@echo off
setlocal

call npm ci
if errorlevel 1 exit /b 1

call npm run build
if errorlevel 1 exit /b 1

call npm run test:run
if errorlevel 1 exit /b 1

call node dist\index.js
if errorlevel 1 exit /b 1

echo CI checks completed successfully
exit /b 0
