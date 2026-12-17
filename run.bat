@echo off
cd /d "%~dp0"
if not exist out mkdir out
javac -encoding UTF-8 -d out src\*.java
if errorlevel 1 (
  echo.
  echo Compilation failed. Please check the error messages above.
  pause
  exit /b 1
)
java -cp out PersonalExpenseTracker
pause
