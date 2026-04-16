@echo off
setlocal enabledelayedexpansion
title File Hash Logger - Absolute Path Fix

:: Force the script to stay in its own folder
cd /d "%~dp0"
set "logfile=%~dp0hash_history.txt"

:start
color 1f
cls
echo =====================================================
echo        HASH LOGGER: FORCED PATH MODE BY Najah
echo =====================================================
echo.
echo [SYSTEM CHECK]
echo Script Folder: %~dp0
echo Target Log:    %logfile%
echo.

:: 1. Force create the file if it doesn't exist
if not exist "%logfile%" (
    echo Initializing Log File... > "%logfile%"
    if not exist "%logfile%" (
        color 4f
        echo [CRITICAL ERROR] Windows blocked file creation.
        echo Try moving this .bat to your Desktop.
        pause
        exit
    )
)

set /p "filename=?? Enter file name: "

:: 2. Existence Check
if not exist "%filename%" (
    color 4f
    echo [!] Housten, We have a problem. File not found. Make sure it's in this folder.
    pause
    goto start
)

:: 3. Algorithm Selection
echo.
echo 1] SHA256  2] SHA1  3] MD5
set /p "choice=Select: "
set "algo=SHA256"
if "%choice%"=="2" set "algo=SHA1"
if "%choice%"=="3" set "algo=MD5"

:: 4. The "Forced Write" Sequence
echo Working on it...
color 1a

:: Use a temporary variable to hold the hash string
for /f "skip=1 delims=" %%h in ('certutil -hashfile "%filename%" %algo% ^| findstr /v "CertUtil"') do (
    set "rawhash=%%h"
    :: Remove spaces from the hash
    set "cleanhash=!rawhash: =!"
)

:: Manually append to the file using full paths
echo -------------------------------------------- >> "%logfile%"
echo DATE: %date% %time% >> "%logfile%"
echo FILE: %filename% >> "%logfile%"
echo HASH: !cleanhash! >> "%logfile%"
echo -------------------------------------------- >> "%logfile%"

color a0
echo.
echo [DONE] Logged to %logfile%
echo Hash: !cleanhash!
echo.
echo Opening log file for you now...
start notepad "%logfile%"
pause
goto start
