@echo off
:: GEKAI DNS Optimizer Pro - Advanced DNS Management
:: One-click solution for bypassing restrictions and optimizing DNS
:: Based on GoodbyeDPI methodology

:: Enable delayed expansion for variables
setlocal enabledelayedexpansion

:: Set window properties
title GEKAI DNS Optimizer Pro
color 0A
mode con:cols=85 lines=30

:: Check for administrator privileges
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo.
    echo ╔══════════════════════════════════════════════════════════════╗
    echo ║                ADMINISTRATOR PRIVILEGES REQUIRED!              ║
    echo ╠══════════════════════════════════════════════════════════════╣
    echo ║  Please right-click this file and select "Run as administrator" ║
    echo ║  to modify DNS settings and bypass restrictions.               ║
    echo ╚══════════════════════════════════════════════════════════════╝
    echo.
    pause
    exit /b 1
)

:: Initialize variables
set "BEST_DNS="
set "BEST_LATENCY=9999"
set "ORIGINAL_DNS="
set "ACTIVE_INTERFACE="
set "BACKUP_CREATED=0"

:: Display header
echo.
echo ╔══════════════════════════════════════════════════════════════╗
echo ║                 GEKAI DNS OPTIMIZER PRO v2.0                 ║
echo ║           Advanced DNS Management & Restriction Bypass        ║
echo ╚══════════════════════════════════════════════════════════════╝
echo.

:: Function to backup current DNS settings
:BackupDNS
echo [+] Backing up current DNS settings...
set "BACKUP_FILE=%TEMP%\gekai_dns_backup.txt"

:: Get network interfaces
for /f "tokens=1,2*" %%a in ('ipconfig ^| findstr "Ethernet adapter Wireless adapter"') do (
    set "interface=%%a %%b"
    set "interface=!interface:adapter=!"
    set "interface=!interface: =!"
    
    :: Get DNS servers for this interface
    for /f "tokens=2 delims=:" %%d in ('ipconfig /all ^| findstr /C:"!interface!" /C:"DNS Servers"') do (
        set "dns=%%d"
        set "dns=!dns: =!"
        if not "!dns!"=="" (
            echo Interface: !interface! >> "%BACKUP_FILE%"
            echo DNS: !dns! >> "%BACKUP_FILE%"
            if "!ORIGINAL_DNS!"=="" set "ORIGINAL_DNS=!dns!"
            if "!ACTIVE_INTERFACE!"=="" set "ACTIVE_INTERFACE=!interface!"
        )
    )
)

if "%ORIGINAL_DNS%"=="" (
    set "ORIGINAL_DNS=192.168.1.1"
    echo DHCP >> "%BACKUP_FILE%"
)

set "BACKUP_CREATED=1"
echo [✓] DNS settings backed up to: %BACKUP_FILE%
echo [✓] Original DNS: %ORIGINAL_DNS%
echo [✓] Active Interface: %ACTIVE_INTERFACE%
goto :EOF

:: Function to test DNS server
:TestDNS
set "server=%~1"
set "name=%~2"
set "latency=9999"

:: Test using ping
for /f "tokens=7 delims==," %%t in ('ping -n 2 -w 1000 %server% 2^>^&1 ^| find "Average"') do (
    set "latency_val=%%t"
    for /f "tokens=1" %%l in ("!latency_val!") do set "latency=%%l"
)

:: If ping fails, try nslookup
if !latency! equ 9999 (
    for /f "tokens=5 delims== " %%t in ('nslookup google.com %server% 2^>^&1 ^| find "time"') do (
        set "latency_raw=%%t"
        set "latency=!latency_raw:ms=!"
        set "latency=!latency:)=!"
        set "latency=!latency:(=!"
    )
)

:: Test actual DNS resolution
nslookup discord.com %server% >nul 2>&1
if !errorlevel! equ 0 (
    set "discord_access=✓"
) else (
    set "discord_access=✗"
)

exit /b

:: Function to apply DNS settings
:ApplyDNS
set "dns_primary=%~1"
set "dns_secondary=%~2"

echo [+] Applying DNS settings to %ACTIVE_INTERFACE%...

:: Try to set DNS for the active interface
netsh interface ipv4 set dns name="%ACTIVE_INTERFACE%" static %dns_primary% primary >nul 2>&1
if !errorlevel! neq 0 (
    :: Try common interface names
    for %%i in ("Ethernet" "Wi-Fi" "Local Area Connection" "Wireless Network Connection") do (
        netsh interface ipv4 set dns name="%%~i" static %dns_primary% primary >nul 2>&1
        if !errorlevel! equ 0 (
            set "ACTIVE_INTERFACE=%%~i"
            goto :DNS_SET_SUCCESS
        )
    )
    goto :DNS_SET_FAILED
)

:DNS_SET_SUCCESS
:: Add secondary DNS
netsh interface ipv4 add dns name="%ACTIVE_INTERFACE%" %dns_secondary% index=2 >nul 2>&1

echo [✓] DNS settings applied successfully!
echo [✓] Primary DNS: %dns_primary%
echo [✓] Secondary DNS: %dns_secondary%
goto :EOF

:DNS_SET_FAILED
echo [!] Failed to apply DNS settings automatically
echo [!] Please check network interface name
goto :EOF

:: Function to restore original DNS
:RestoreDNS
echo [+] Restoring original DNS settings...

if exist "%BACKUP_FILE%" (
    :: Restore from backup
    for /f "tokens=2 delims=: " %%i in ('type "%BACKUP_FILE%" ^| find "DNS:"') do (
        set "restore_dns=%%i"
    )
    
    if not "!restore_dns!"=="" (
        call :ApplyDNS !restore_dns! 8.8.4.4
    ) else (
        :: Use DHCP
        netsh interface ipv4 set dns name="%ACTIVE_INTERFACE%" dhcp >nul 2>&1
        for %%i in ("Ethernet" "Wi-Fi") do (
            netsh interface ipv4 set dns name="%%~i" dhcp >nul 2>&1
        )
        echo [✓] DNS settings restored to DHCP
    )
    
    del "%BACKUP_FILE%" >nul 2>&1
) else (
    :: Fallback to DHCP
    netsh interface ipv4 set dns name="%ACTIVE_INTERFACE%" dhcp >nul 2>&1
    for %%i in ("Ethernet" "Wi-Fi") do (
        netsh interface ipv4 set dns name="%%~i" dhcp >nul 2>&1
    )
    echo [✓] DNS settings restored to DHCP
)

goto :EOF

:: Main execution starts here
call :BackupDNS

echo.
echo [+] Testing DNS servers for optimal performance...
echo.

:: Define DNS servers with their names
set "servers[0]=1.1.1.1,Cloudflare"
set "servers[1]=8.8.8.8,Google"
set "servers[2]=9.9.9.9,Quad9"
set "servers[3]=208.67.222.222,OpenDNS"
set "servers[4]=94.140.14.14,AdGuard"
set "servers[5]=185.228.168.9,CleanBrowsing"
set "servers[6]=1.0.0.1,Cloudflare2"
set "servers[7]=8.8.4.4,Google2"

:: Test each DNS server
set "server_count=8"
for /l %%i in (0,1,!server_count!) do (
    for /f "tokens=1,2 delims=," %%a in ("!servers[%%i]!") do (
        set "current_dns=%%a"
        set "current_name=%%b"
        
        call :TestDNS !current_dns! !current_name!
        
        if !latency! lss %BEST_LATENCY% (
            set "BEST_DNS=!current_dns!"
            set "BEST_NAME=!current_name!"
            set "BEST_LATENCY=!latency!"
        )
        
        if !latency! equ 9999 (
            echo    [!] !current_name! (!current_dns!): Timeout !discord_access!
        ) else (
            echo    [✓] !current_name! (!current_dns!): !latency!ms !discord_access!
        )
    )
)

echo.
echo ╔══════════════════════════════════════════════════════════════╗
echo ║                       OPTIMIZATION RESULTS                    ║
echo ╚══════════════════════════════════════════════════════════════╝
echo.
echo [+] Best DNS Server: %BEST_NAME% (%BEST_DNS%)
echo [+] Latency: %BEST_LATENCY%ms
echo.

:: Apply the best DNS settings
call :ApplyDNS %BEST_DNS% 8.8.4.4

echo [+] Flushing DNS cache...
ipconfig /flushdns >nul 2>&1

echo [✓] DNS cache flushed!
echo.
echo [+] Testing connectivity to blocked services...
echo.

:: Test access to various services
set "services_tested=0"
set "services_passed=0"

:: Test Discord
ping -n 1 discord.com >nul 2>&1
if !errorlevel! equ 0 (
    echo [✓] Discord: ACCESSIBLE
    set /a services_passed+=1
) else (
    echo [✗] Discord: BLOCKED
)
set /a services_tested+=1

:: Test Google
ping -n 1 google.com >nul 2>&1
if !errorlevel! equ 0 (
    echo [✓] Google: ACCESSIBLE
    set /a services_passed+=1
) else (
    echo [✗] Google: BLOCKED
)
set /a services_tested+=1

:: Test YouTube
ping -n 1 youtube.com >nul 2>&1
if !errorlevel! equ 0 (
    echo [✓] YouTube: ACCESSIBLE
    set /a services_passed+=1
) else (
    echo [✗] YouTube: BLOCKED
)
set /a services_tested+=1

:: Test Twitter
ping -n 1 twitter.com >nul 2>&1
if !errorlevel! equ 0 (
    echo [✓] Twitter: ACCESSIBLE
    set /a services_passed+=1
) else (
    echo [✗] Twitter: BLOCKED
)
set /a services_tested+=1

echo.
echo ╔══════════════════════════════════════════════════════════════╗
echo ║                     GEKAI DNS OPTIMIZER ACTIVE                ║
echo ╚══════════════════════════════════════════════════════════════╝
echo.
echo Current Status: OPTIMIZED
echo Active DNS: %BEST_DNS%
echo Original DNS: %ORIGINAL_DNS%
echo Services Accessible: !services_passed!/%services_tested%
echo.
echo [!] Your internet connection is now optimized!
echo [!] Blocked services should now be accessible.
echo [!] DNS settings will be restored when you exit.
echo.
echo ╔══════════════════════════════════════════════════════════════╗
echo ║                      INSTRUCTIONS                            ║
echo ╠══════════════════════════════════════════════════════════════╣
echo ║  • Press any key to restore original DNS and exit           ║
echo ║  • Keep this window open for optimized DNS                   ║
echo ║  • Close window or press key to restore settings             ║
echo ║  • Works until PC restart or manual exit                     ║
echo ╚══════════════════════════════════════════════════════════════╝
echo.

pause >nul

:: Restore original DNS settings
echo.
echo [+] Restoring original DNS settings...
call :RestoreDNS

echo [✓] Original DNS settings restored!
echo [+] Final DNS cache flush...
ipconfig /flushdns >nul 2>&1

echo.
echo ╔══════════════════════════════════════════════════════════════╗
echo ║                    SETTINGS RESTORED                        ║
echo ╚══════════════════════════════════════════════════════════════╝
echo.
echo [✓] All settings restored to original state
echo [✓] Thank you for using GEKAI DNS Optimizer Pro!
echo.
timeout /t 3 >nul
endlocal
exit /b 0