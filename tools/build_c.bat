@echo off
setlocal

REM 사용법:
REM   tools\build_c.bat c\basics\c_practice1.c

set "SRC=%~1"
if "%SRC%"=="" (
  echo Usage: tools\build_c.bat ^<path-to-c-file^>
  exit /b 1
)

set "OUTDIR=C:\Dev\build\c"
if not exist "%OUTDIR%" mkdir "%OUTDIR%"

set "OUT=%OUTDIR%\%~n1.exe"

gcc "%SRC%" -Wall -Wextra -O2 -o "%OUT%"
if errorlevel 1 (
  echo [FAIL] Compile error.
  exit /b 1
)

echo [OK] Built: "%OUT%"
endlocal
