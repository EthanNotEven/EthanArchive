@echo off
setlocal

REM =====================================
REM Keep First Commit Content Only
REM Remove All Other History
REM =====================================

set REPO_URL=https://github.com/EthanNotEven/EthanArchive

echo.
echo WARNING!
echo This will:
echo   - Keep the CONTENT from the first commit
echo   - Delete ALL commit history
echo   - Create a NEW repository with ONE commit
echo   - Force push to remote
echo.

set /p confirm=Type Y to continue: 

if /I not "%confirm%"=="Y" (
    echo Cancelled.
    pause
    exit /b
)

echo.
echo Locating first commit...

for /f %%i in ('git rev-list --max-parents^=0 HEAD') do (
    set FIRST_COMMIT=%%i
    goto found
)

:found

echo First commit:
echo %FIRST_COMMIT%

echo.
echo Restoring files from first commit...
git checkout %FIRST_COMMIT% -- .

echo.
echo Removing Git history...
rmdir /s /q .git

echo.
echo Creating new repository...
git init -b main

echo.
echo Installing Git LFS...
git lfs install

echo.
echo Adding files...
git add .

echo.
echo Creating new Initial Commit...
git commit -m "Initial commit"

echo.
echo Configuring remote...
git remote add origin %REPO_URL%

echo.
echo Force pushing...
git push -u --force origin main

echo.
echo =====================================
echo COMPLETE
echo =====================================
echo.
echo Repository now contains:
echo   - Contents from the ORIGINAL first commit
echo   - Only ONE commit in history
echo.

pause