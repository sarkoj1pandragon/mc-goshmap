@echo off
rem ============================================================
rem tools\audit.cmd - delivery audit (= python tools\phase1_audit.py)
rem exit code: 0 all pass; 1 has FAIL
rem ============================================================
call "%~dp0py.cmd" "%~dp0phase1_audit.py" %*
exit /b %ERRORLEVEL%
