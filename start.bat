@echo off
echo Starting Machine Maintenance Scheduler...
echo.

echo Checking if MySQL is running...
tasklist /FI "IMAGENAME eq mysqld.exe" 2>NUL | find /I /N "mysqld.exe">NUL
if "%ERRORLEVEL%"=="0" (
    echo ✓ MySQL is running
) else (
    echo ✗ MySQL is not running. Please start MySQL service first.
    echo   You can start it from Services or MySQL Workbench
    pause
    exit /b 1
)

echo.
echo Starting Backend Server (Port 3001)...
start "Backend Server" cmd /k "cd /d backend && npm start"

echo Waiting for backend to initialize...
timeout /t 5 /nobreak >nul

echo.
echo Starting Frontend Client (Port 3000)...
start "Frontend Client" cmd /k "cd /d client && npm start"

echo.
echo ✓ Machine Maintenance Scheduler is starting up!
echo.
echo Backend API: http://localhost:3001
echo Frontend App: http://localhost:3000
echo.
echo Press any key to close this window...
pause >nul