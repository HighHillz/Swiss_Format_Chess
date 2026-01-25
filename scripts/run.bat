@echo off
setlocal

:: Navigate to project root
cd /d "%~dp0\.."

:: Check for make/mingw32-make
where make >nul 2>nul
if %ERRORLEVEL% EQU 0 (
    echo Building using Makefile...
    make && swiss_management.exe
    goto :end
)

where mingw32-make >nul 2>nul
if %ERRORLEVEL% EQU 0 (
    echo Building using mingw32-make...
    mingw32-make && swiss_management.exe
    goto :end
)

:: Manual compilation
echo Makefile build failed or make not found. Compiling manually...
if not exist build mkdir build
g++ -std=c++17 -Iinclude source\*.cpp -o swiss_management.exe
if %ERRORLEVEL% EQU 0 (
    swiss_management.exe
)

:end
pause 
