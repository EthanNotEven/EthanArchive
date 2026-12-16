@echo off
setlocal

REM =====================================
REM Git History Reset Script
REM =====================================

set REPO_URL=https://github.com/EthanNotEven/EthanArchive

echo.
echo WARNING!
echo This will:
echo   1. Delete ALL Git history
echo   2. Create a new repository
echo   3. Create a new Initial Commit
echo   4. Force-push to the remote repository
echo.
echo Repository:
echo %CD%
echo.

set /p confirm=Type Y to continue: 

if /I not "%confirm%"=="Y" (
    echo Cancelled.
    pause
    exit /b
)

if exist .git (
    echo Removing old Git history...
    rmdir /s /q .git
)

echo Initializing Git...
git init -b main

echo Installing Git LFS...
git lfs install

echo Adding files...
git add .

echo Creating Initial Commit...
git commit -m "Initial commit"

echo Adding Remote...
git remote add origin %REPO_URL%

echo Force Pushing...
git push -u --force origin main

echo.
echo =====================================
echo COMPLETED
echo =====================================
echo.

pause