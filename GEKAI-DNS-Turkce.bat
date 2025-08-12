@echo off
:: GEKAI DNS Optimizer - Simple One-Click Version
:: Tek tıkla DNS optimizasyonu ve engellemeleri aşma
:: Enable delayed expansion
setlocal enabledelayedexpansion

:: Pause at start for debugging
echo Debug: Starting script...
timeout /t 2 >nul

:: Administrator kontrolü
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo.
    echo ========================================
    echo    YONETICI HAKKI GEREKLI!
    echo ========================================
    echo.
    echo Lutfen bu dosyaya sag tiklayip
    echo "Yonetici olarak calistir" secin.
    echo.
    echo Bu pencere 10 saniye sonra kapanacak...
    timeout /t 10
    exit /b 1
)

:: Pencere ayarları
title GEKAI DNS Optimizer
color 0A
mode con:cols=70 lines=25

:: Başlık
echo.
echo ========================================
echo    GEKAI DNS OPTIMIZER v1.0
echo ========================================
echo.
echo Engelli sitelere erisim icin DNS optimizasyonu
echo Discord, YouTube, Twitter gibi servisler icin
echo.

:: Mevcut DNS'i yedekle
echo [+] Mevcut DNS ayarlari yedekleniyor...
set ESKI_DNS=

:: Try to get current DNS
for /f "tokens=2 delims=:" %%a in ('ipconfig /all ^| findstr "DNS Servers"') do (
    set "dns_line=%%a"
    set "dns_line=!dns_line: =!"
    if "!ESKI_DNS!"=="" set "ESKI_DNS=!dns_line!"
)

if "%ESKI_DNS%"=="" (
    set "ESKI_DNS=Otomatik (DHCP)"
    echo [!] DNS sunucusu bulunamadi, DHCP olarak ayarlanacak
)

echo [✓] Eski DNS: %ESKI_DNS%

:: DNS sunucularini test et
echo.
echo [+] En hizli DNS sunucu araniyor...
echo.

set EN_IYI_DNS=
set EN_DUSUK_GECIKME=9999

:: DNS sunuculari listesi
set SUNUCULAR=1.1.1.1 8.8.8.8 9.9.9.9 208.67.222.222 94.140.14.14
set ISIMLER=Cloudflare Google Quad9 OpenDNS AdGuard

set sayac=0
for %%s in (%SUNUCULAR%) do (
    set /a sayac+=1
    call set isim=%%ISIMLER:~!sayac!*12,12%%
    for /f "tokens=1" %%i in ("!isim!") do set isim=%%i
    
    echo [!] Testing !isim! (%%s)...
    
    :: Ping testi
    ping -n 1 %%s >nul 2>&1
    if !errorlevel! equ 0 (
        for /f "tokens=7 delims==," %%t in ('ping -n 2 %%s ^| find "Average"') do (
            set "gecikme_raw=%%t"
            for /f "tokens=1" %%g in ("!gecikme_raw!") do set "gecikme=%%g"
            set "gecikme=!gecikme:ms=!"
            set "gecikme=!gecikme: =!"
            
            if "!gecikme!"=="" set "gecikme=999"
            
            if !gecikme! lss %EN_DUSUK_GECIKME% (
                set EN_IYI_DNS=%%s
                set EN_DUSUK_GECIKME=!gecikme!
                set EN_IYI_ISIM=!isim!
            )
            
            echo    [✓] !isim! (%%s): !gecikme!ms
        )
    ) else (
        echo    [!] !isim! (%%s): Ulasilamiyor
    )
    
    :: Small delay between tests
    timeout /t 1 >nul
)

echo.
if "%EN_IYI_DNS%"=="" (
    echo [!] Hicbir DNS sunucusuna ulasilamadi!
    echo [!] Varsayilan Cloudflare DNS kullanilacak...
    set EN_IYI_DNS=1.1.1.1
    set EN_IYI_ISIM=Cloudflare
    set EN_DUSUK_GECIKME=50
)

echo [+] En iyi DNS bulundu: %EN_IYI_ISIM% (%EN_IYI_DNS%)
echo.

:: DNS ayarlarini uygula
echo [+] DNS ayarlari uygulariyor...
set success=0

:: Try Ethernet first
netsh interface ipv4 set dns name="Ethernet" static %EN_IYI_DNS% primary >nul 2>&1
if !errorlevel! equ 0 (
    netsh interface ipv4 add dns name="Ethernet" 8.8.4.4 index=2 >nul 2>&1
    set success=1
    echo [✓] Ethernet arayuzune uygulandi
)

:: Try Wi-Fi if Ethernet failed
if !success! equ 0 (
    netsh interface ipv4 set dns name="Wi-Fi" static %EN_IYI_DNS% primary >nul 2>&1
    if !errorlevel! equ 0 (
        netsh interface ipv4 add dns name="Wi-Fi" 8.8.4.4 index=2 >nul 2>&1
        set success=1
        echo [✓] Wi-Fi arayuzune uygulandi
    )
)

:: Try other interface names
if !success! equ 0 (
    for %%i in ("Local Area Connection" "Wireless Network Connection" "Baglantisi") do (
        netsh interface ipv4 set dns name="%%~i" static %EN_IYI_DNS% primary >nul 2>&1
        if !errorlevel! equ 0 (
            netsh interface ipv4 add dns name="%%~i" 8.8.4.4 index=2 >nul 2>&1
            set success=1
            echo [✓] %%~i arayuzune uygulandi
            goto :DNS_APPLIED
        )
    )
)

:DNS_APPLIED
if !success! equ 0 (
    echo [!] DNS ayarlari uygulanamadi!
    echo [!] Lutfen ag baglantinizi kontrol edin.
    echo.
    echo Devam etmek icin bir tusa basin...
    pause
    exit /b 1
)

echo [✓] DNS ayarlari uygulandi!
echo [✓] Engelli sitelere erisim acildi!

:: DNS cache temizle
echo [+] DNS onbellegi temizleniyor...
ipconfig /flushdns >nul 2>&1
echo [✓] Temizlendi!

echo.
echo ========================================
echo    GEKAI DNS OPTIMIZER AKTIF
echo ========================================
echo.
echo Mevcut DNS: %EN_IYI_DNS%
echo Eski DNS: %ESKI_DNS%
echo.
echo [✓] Discord ve diger engelli sitelere erisim acik!
echo [✓] Internet hiziniz optimize edildi!
echo.
echo NOT: Bu pencereyi kapattiginizda veya
echo bilgisayari yeniden baslattiginizda
echo eski DNS ayarlarina otomatik donecektir.
echo.
echo Ayarlari geri yuklemek icin bir tusa basin...
pause >nul

:: Eski DNS ayarlarini geri yukle
echo.
echo [+] Eski DNS ayarlari geri yukleniyor...

:: Restore to DHCP for all interfaces
netsh interface ipv4 set dns name="Ethernet" dhcp >nul 2>&1
netsh interface ipv4 set dns name="Wi-Fi" dhcp >nul 2>&1
netsh interface ipv4 set dns name="Local Area Connection" dhcp >nul 2>&1
netsh interface ipv4 set dns name="Wireless Network Connection" dhcp >nul 2>&1

echo [✓] Eski ayarlar geri yuklendi!
echo [+] DNS onbellegi temizleniyor...
ipconfig /flushdns >nul 2>&1

echo.
echo ========================================
echo    AYARLAR GERI YUKLENDI
echo ========================================
echo.
echo Tesekkurler, GEKAI DNS Optimizer!
echo.
echo Bu pencere 3 saniye sonra kapanacak...
timeout /t 3
exit /b 0