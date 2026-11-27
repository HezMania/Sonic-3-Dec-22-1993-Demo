@echo off
pushd "%~dp0"
python build.py %*
set "build_result=%errorlevel%"
popd
if not "%build_result%"=="0" pause
exit /b %build_result%
