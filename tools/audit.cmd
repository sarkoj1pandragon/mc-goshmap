@echo off
rem ============================================================
rem tools\audit.cmd - delivery audit：数据包 + 文档引用
rem exit code: 0 all pass; 1 has FAIL
rem ============================================================
call "%~dp0py.cmd" "%~dp0phase1_audit.py" %*
if errorlevel 1 exit /b 1
call "%~dp0py.cmd" "%~dp0docref_check.py"
exit /b %ERRORLEVEL%
