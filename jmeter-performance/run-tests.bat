@echo off
setlocal
cd /d "%~dp0"
set "JMETER="
if defined JMETER_HOME set "JMETER=%JMETER_HOME%\bin\jmeter.bat"
if not defined JMETER for /f "delims=" %%i in ('dir /s /b "%USERPROFILE%\Downloads\jmeter.bat" 2^>nul') do set "JMETER=%%i"
if not defined JMETER set "JMETER=jmeter"

if exist results rmdir /s /q results
if exist report rmdir /s /q report
mkdir results

call "%JMETER%" -n -t test-plans\blazedemo_booking.jmx -l results\results.jtl -j results\jmeter.log -e -o report %*
echo.
echo HTML report: report\index.html
