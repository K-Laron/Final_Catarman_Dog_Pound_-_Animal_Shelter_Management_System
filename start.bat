@echo off
TITLE Catarman Dog Pound System
echo ðŸ” Searching for PHP...

set PHP_BIN=c:\xampp\php\php.exe
if not exist "%PHP_BIN%" (
    set PHP_BIN=php
)

echo âœ… Using PHP: %PHP_BIN%
echo.
echo ðŸš€ Starting Backend Server (Port 8000)...
start "Backend Server" /MIN "%PHP_BIN%" -S 0.0.0.0:8000 -t backend/public backend/public/index.php

echo ðŸš€ Starting Frontend Server (Port 3000)...
start "Frontend Server" /MIN "%PHP_BIN%" -S 0.0.0.0:3000 -t frontend

echo.
echo âœ¨ Application Launched!
echo.
echo Opening Browser...
timeout /t 2 >nul
start http://localhost:3000

echo.
echo âš ï¸  DO NOT CLOSE THIS WINDOW
echo âš ï¸  Close the other two black windows to stop the servers.
echo.
pause
