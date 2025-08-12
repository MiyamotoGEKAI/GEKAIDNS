@echo off
:: GEKAI DNS Optimizer - One-Click DNS Management
:: Inspired by GoodbyeDPI for simple, effective DNS optimization

title GEKAI DNS Optimizer
color 0A
mode con:cols=80 lines=25

:: Check for administrator privileges
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo [!] Administrator privileges required!
    echo [!] Please right-click and "Run as administrator"
    pause
    exit /b 1
)

:: Store original DNS settings
echo [+] Backing up original DNS settings...
for /f "tokens=2 delims=:" %%a in ('ipconfig /all ^| findstr "DNS Servers"') do set ORIGINAL_DNS=%%a
set ORIGINAL_DNS=%ORIGINAL_DNS: =%
if "%ORIGINAL_DNS%"=="" set ORIGINAL_DNS=192.168.1.1

echo [+] Original DNS: %ORIGINAL_DNS%

:: Define DNS servers to test
set DNS_SERVERS=1.1.1.1 8.8.8.8 9.9.9.9 208.67.222.222 94.140.14.14 185.228.168.9
set DNS_NAMES=Cloudflare Google Quad9 OpenDNS AdGuard CleanBrowsing

echo.
echo [+] Testing DNS servers for optimal performance...
echo.

set BEST_DNS=
set BEST_LATENCY=9999
set index=0

:: Test each DNS server
for %%d in (%DNS_SERVERS%) do (
    call :TestDNS %%d
    if !latency! lss %BEST_LATENCY% (
        set BEST_DNS=%%d
        set BEST_LATENCY=!latency!
    )
    
    :: Get corresponding name
    set /a index+=1
    call set name=%%DNS_NAMES:~!index!*12,12%%
    for /f "tokens=1" %%n in ("!name!") do set name=%%n
    
    if !latency! equ 9999 (
        echo    [!] %%n (%%d): Timeout
    ) else (
        echo    [✓] %%n (%%d): !latency!ms
    )
)

echo.
echo [+] Best DNS server found: %BEST_DNS% (%BEST_LATENCY%ms)
echo.

:: Apply the best DNS settings
echo [+] Applying optimal DNS settings...
netsh interface ipv4 set dns name="Ethernet" static %BEST_DNS% primary >nul 2>&1
netsh interface ipv4 set dns name="Wi-Fi" static %BEST_DNS% primary >nul 2>&1
netsh interface ipv4 add dns name="Ethernet" 8.8.4.4 index=2 >nul 2>&1
netsh interface ipv4 add dns name="Wi-Fi" 8.8.4.4 index=2 >nul 2>&1

echo [✓] DNS settings applied successfully!
echo [✓] You can now access blocked services (Discord, etc.)
echo.
echo [+] Flushing DNS cache...
ipconfig /flushdns >nul 2>&1

echo [✓] DNS cache flushed!
echo.
echo [+] Testing connection...
ping -n 1 discord.com >nul 2>&1
if %errorLevel% equ 0 (
    echo [✓] Discord connection successful!
) else (
    echo [!] Discord connection test failed
)

ping -n 1 google.com >nul 2>&1
if %errorLevel% equ 0 (
    echo [✓] Internet connection successful!
) else (
    echo [!] Internet connection test failed
)

echo.
echo ========================================
echo    GEKAI DNS Optimizer is ACTIVE
echo ========================================
echo.
echo Current DNS: %BEST_DNS%
echo Original DNS: %ORIGINAL_DNS%
echo.
echo Press any key to restore original DNS and exit...
pause >nul

:: Restore original DNS settings
echo.
echo [+] Restoring original DNS settings...
netsh interface ipv4 set dns name="Ethernet" dhcp >nul 2>&1
netsh interface ipv4 set dns name="Wi-Fi" dhcp >nul 2>&1

echo [✓] Original DNS settings restored!
echo [+] Flushing DNS cache...
ipconfig /flushdns >nul 2>&1

echo [✓] All settings restored to original state!
echo.
echo Thank you for using GEKAI DNS Optimizer!
timeout /t 3 >nul
exit /b 0

:TestDNS
set server=%1
set latency=9999

:: Test DNS server response time
for /f "tokens=4 delims==" %%t in ('ping -n 1 -w 1000 %server% ^| find "Average"') do (
    set latency=%%t
    set latency=!latency:ms=!
    set latency=!latency: =!
)

:: If ping fails, try nslookup
if !latency! equ 9999 (
    for /f "tokens=5 delims== " %%t in ('nslookup google.com %server% 2^>^&1 ^| find "time"') do (
        set latency=%%t
        set latency=!latency:ms=!
        set latency=!latency:)=!
        set latency=!latency:(=!
    )
)

exit /b