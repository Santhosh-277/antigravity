@echo off
echo ==============================================
echo   🗳️  Starting Voting System...
echo ==============================================

:: Check for node_modules
if not exist "server\node_modules\" (
    echo [1/4] Installing backend dependencies...
    cd server && call npm.cmd install && cd ..
)

if not exist "client\node_modules\" (
    echo [2/4] Installing frontend dependencies...
    cd client && call npm.cmd install && cd ..
)

echo [3/4] Starting Backend Server (Port 5000)...
start /B "Backend" cmd /c "cd server && npm.cmd run dev"

echo [4/4] Starting Frontend Server (Port 3000)...
start /B "Frontend" cmd /c "cd client && npm.cmd run dev"

echo.
echo ==============================================
echo   ✅ Application is starting!
echo   Frontend: http://localhost:3000
echo   Backend:  http://localhost:5000
echo ==============================================
echo.
echo Press any key to stop the servers...
pause > nul

:: Kill processes on exit
taskkill /F /IM node.exe /T 2>nul
exit
