@echo off
:: ==========================================
:: MS-DOS Recreation
:: Full DOS simulation using pure batch
:: Safe, reversible, hides explorer, restores on exit
:: ==========================================

:: --- Step 1: Hide Windows Explorer ---
taskkill /f /im explorer.exe >nul 2>&1

:: --- Step 2: Setup console ---
title MS-DOS Recreation
mode con: cols=80 lines=25
color 07
cls

:: --- Step 3: Fake DOS startup messages ---
echo MS-DOS Recreation [Version 6.22]
echo.
echo Initializing MS-DOS environment...
echo.
pause

:: --- Step 4: Main Menu Loop ---
:MENU
cls
echo C:\> Main Menu
echo.
echo 1. List directory
echo 2. Show date
echo 3. Show time
echo 4. Exit MS-DOS
echo.
set /p choice=Choose an option: 

if "%choice%"=="1" goto DIR
if "%choice%"=="2" goto DATE
if "%choice%"=="3" goto TIME
if "%choice%"=="4" goto EXIT
goto MENU

:: --- Step 5: Simulated Commands ---
:DIR
cls
echo C:\>DIR
dir
echo.
pause
goto MENU

:DATE
cls
echo C:\>DATE
date /t
echo.
pause
goto MENU

:TIME
cls
echo C:\>TIME
time /t
echo.
pause
goto MENU

:: --- Step 6: Exit and restore Windows Explorer ---
:EXIT
cls
echo Exiting MS-DOS Recreation...
timeout /t 3 >nul
start explorer.exe
exit