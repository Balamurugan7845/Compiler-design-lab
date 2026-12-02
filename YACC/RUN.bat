@echo off
setlocal
cd /d "%~dp0"
title YACC Arithmetic Expression Parser

set "PATH=%LOCALAPPDATA%\Microsoft\WinGet\Links;%LOCALAPPDATA%\Microsoft\WinGet\Packages\WinFlexBison.win_flex_bison_Microsoft.Winget.Source_8wekyb3d8bbwe;%LOCALAPPDATA%\Microsoft\WinGet\Packages\BrechtSanders.WinLibs.POSIX.UCRT_Microsoft.Winget.Source_8wekyb3d8bbwe\mingw64\bin;%PATH%"

set "BISON="
where win_bison >nul 2>&1 && set "BISON=win_bison"
if not defined BISON where bison >nul 2>&1 && set "BISON=bison"

set "FLEX="
where win_flex >nul 2>&1 && set "FLEX=win_flex"
if not defined FLEX where flex >nul 2>&1 && set "FLEX=flex"

where gcc >nul 2>&1
if errorlevel 1 goto :missing_tools
if not defined BISON goto :missing_tools
if not defined FLEX goto :missing_tools

echo Generating parser and lexer...
%BISON% -dy parser.y
if errorlevel 1 goto :build_failed

%FLEX% --wincompat lexer.l
if errorlevel 1 goto :build_failed

echo Compiling parser.exe...
gcc y.tab.c lex.yy.c -o parser.exe
if errorlevel 1 goto :build_failed

echo.
echo Starting parser...
echo.
parser.exe
echo.
pause
exit /b

:missing_tools
echo Required tools (win_bison/bison, win_flex/flex, gcc) were not found in PATH.
echo Installing via winget...
winget install --id WinFlexBison.win_flex_bison --accept-package-agreements --accept-source-agreements --silent
winget install --id BrechtSanders.WinLibs.POSIX.UCRT --accept-package-agreements --accept-source-agreements --silent
echo Please close this window and double-click RUN.bat again.
pause
exit /b 1

:build_failed
echo.
echo Build failed.
pause
exit /b 1
