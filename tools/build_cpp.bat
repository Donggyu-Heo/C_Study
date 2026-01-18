@echo off
setlocal

REM 사용법:
REM   tools\build_cpp.bat c\cpp\cpp_practice1.cpp
REM   (또는 네 폴더 구조에 맞게 경로만 바꿔서)

set "SRC=%~1"
if "%SRC%"=="" (
  echo Usage: tools\build_cpp.bat ^<path-to-cpp-file^>
  exit /b 1
)

set "OUTDIR=C:\Dev\build\cpp"
if not exist "%OUTDIR%" mkdir "%OUTDIR%"

set "OUT=%OUTDIR%\%~n1.exe"

g++ "%SRC%" -Wall -Wextra -O2 -o "%OUT%"
if errorlevel 1 (
  echo [FAIL] Compile error.
  exit /b 1
)

echo [OK] Built: "%OUT%"
endlocal
