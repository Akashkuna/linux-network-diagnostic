@echo off
setlocal EnableDelayedExpansion
for /f "tokens=1-3 delims=/- " %%a in ("%date%") do (
    set YYYY=%%c
    set MM=%%a
    set DD=%%b
)
for /f "tokens=1-2 delims=: " %%a in ("%time%") do (
    set HH=%%a
    set MIN=%%b
)
set HOST=%COMPUTERNAME%
set REPORT=%USERPROFILE%\Documents\network_report_%HOST%_%YYYY%-%MM%-%DD%_%HH%%MIN%.txt
echo Network Diagnostic Report - %date% %time% > "%REPORT%"
echo Host: %HOST% >> "%REPORT%"
echo. >> "%REPORT%"
echo === Interfaces (ipconfig /all) === >> "%REPORT%"
ipconfig /all >> "%REPORT%"
echo. >> "%REPORT%"
echo === Routing Table (route print) === >> "%REPORT%"
route print >> "%REPORT%"
echo. >> "%REPORT%"
echo === DNS Configuration (from ipconfig) === >> "%REPORT%"
ipconfig /all | findstr /I "DNS" >> "%REPORT%"
echo. >> "%REPORT%"
echo === Connectivity (ping tests) === >> "%REPORT%"
ping -n 4 1.1.1.1 >> "%REPORT%"
ping -n 4 8.8.8.8 >> "%REPORT%"
ping -n 4 google.com >> "%REPORT%"
echo. >> "%REPORT%"
echo === Traceroute to google.com === >> "%REPORT%"
tracert -d -h 30 google.com >> "%REPORT%"
echo. >> "%REPORT%"
echo === Open TCP Ports === >> "%REPORT%"
netstat -ano -p tcp >> "%REPORT%"
echo. >> "%REPORT%"
echo === Open UDP Ports === >> "%REPORT%"
netstat -ano -p udp >> "%REPORT%"
echo. >> "%REPORT%"
echo === DNS Resolution (nslookup google.com) === >> "%REPORT%"
nslookup google.com >> "%REPORT%"
echo. >> "%REPORT%"
echo Report saved to: %REPORT%
echo.
echo Done! Report saved to:
echo %REPORT%
pause
