@echo off
rem ============================================================
rem tools\py.cmd - run a python script with the first working interpreter
rem usage: tools\py.cmd tools\phase1_audit.py [args...]
rem ============================================================
setlocal EnableDelayedExpansion
set "SCRIPT=%~1"
if "%SCRIPT%"=="" (
  echo usage: tools\py.cmd ^<script^> [args...]
  exit /b 2
)
shift
set "ARGS="
:args
if "%~1"=="" goto run
set "ARGS=!ARGS! "%~1""
shift
goto args

:run
if defined GOSH_PY (
  "%GOSH_PY%" "%SCRIPT%" !ARGS!
  exit /b !ERRORLEVEL!
)
set "DSHPY=C:\Users\xuaid\.dsh\dsh-runtimes\dsh-primary-runtime\dependencies\python\python.exe"
if exist "%DSHPY%" (
  "%DSHPY%" "%SCRIPT%" !ARGS!
  exit /b !ERRORLEVEL!
)
python -c "import sys" >nul 2>nul
if not errorlevel 1 (
  python "%SCRIPT%" !ARGS!
  exit /b !ERRORLEVEL!
)
py -3 -c "import sys" >nul 2>nul
if not errorlevel 1 (
  py -3 "%SCRIPT%" !ARGS!
  exit /b !ERRORLEVEL!
)
echo [ERROR] No working Python found. Install Python 3.10+ and add it to PATH,
echo         or set env var GOSH_PY to python.exe
exit /b 1
