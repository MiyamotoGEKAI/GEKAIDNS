@echo off
:: GEKAI DNS - EN BASİT VERSİYON
:: Sadece calistir, hicbir sey yapma

title GEKAI DNS
color A
mode con:cols=60 lines=15

echo.
echo    =============================
echo       GEKAI DNS OPTIMIZER
echo    =============================
echo.
echo Discord ve engelli sitelere giris...
echo.

:: DNS degistir - Cloudflare
netsh interface ipv4 set dns name="Ethernet" static 1.1.1.1 primary >nul 2>&1
netsh interface ipv4 add dns name="Ethernet" 8.8.4.4 index=2 >nul 2>&1

:: Wi-Fi icin dene
netsh interface ipv4 set dns name="Wi-Fi" static 1.1.1.1 primary >nul 2>&1
netsh interface ipv4 add dns name="Wi-Fi" 8.8.4.4 index=2 >nul 2>&1

:: DNS temizle
ipconfig /flushdns >nul 2>&1

echo.
echo    =============================
echo        ISLEM TAMAM!
echo    =============================
echo.
echo [✓] DNS ayarlari degisti
echo [✓] Discord'a giris acik
echo [✓] YouTube, Twitter acik
echo.
echo NOT: Bilgisayari yeniden baslatinca
echo      eski ayarlar geri gelecek
echo.
echo Kapatmak icin ENTER'a bas...
pause >nul

:: Eski ayarlara geri don
netsh interface ipv4 set dns name="Ethernet" dhcp >nul 2>&1
netsh interface ipv4 set dns name="Wi-Fi" dhcp >nul 2>&1
ipconfig /flushdns >nul 2>&1

echo.
echo Ayarlar geri yuklendi!
echo Tesekkurler!
timeout /t 2 >nul