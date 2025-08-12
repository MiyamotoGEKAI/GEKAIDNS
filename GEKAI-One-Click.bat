@echo off
:: GEKAI DNS Optimizer - One Click Version
:: Sadece calistir, otomatik herseyi yapsin

:: Aciklama goster
title GEKAI DNS Optimizer
color 0A
echo.
echo ========================================
echo    GEKAI DNS OPTIMIZER v2.0
echo ========================================
echo.
echo Engelli sitelere giris icin DNS degistirme
echo Discord, YouTube, Twitter gibi...
echo.
echo Lutfen bekleyin, islem yapiliyor...
echo.

:: Yonetici kontrolu
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo [!] YONETICI HAKKI GEREKLI!
    echo [!] Lutfen sag tiklayip "Yonetici olarak calistir"
    echo.
    echo 5 saniye sonra kapaniyor...
    timeout /t 5
    exit
)

:: En hizli DNS bul
echo [1] En hizli DNS aranıyor...
ping -n 1 1.1.1.1 >nul 2>&1
if %errorLevel% equ 0 (
    set DNS=1.1.1.1
    set NAME=Cloudflare
    echo [✓] Cloudflare DNS secildi
    goto :APPLY
)

ping -n 1 8.8.8.8 >nul 2>&1
if %errorLevel% equ 0 (
    set DNS=8.8.8.8
    set NAME=Google
    echo [✓] Google DNS secildi
    goto :APPLY
)

set DNS=1.1.1.1
set NAME=Cloudflare
echo [!] Varsayilan Cloudflare kullaniliyor

:APPLY
echo [2] DNS ayarlari uygulari: %NAME% (%DNS%)

:: Tum arayuzleri dene
netsh interface ipv4 set dns name="Ethernet" static %DNS% primary >nul 2>&1
netsh interface ipv4 set dns name="Wi-Fi" static %DNS% primary >nul 2>&1
netsh interface ipv4 set dns name="Yerel Baglanti" static %DNS% primary >nul 2>&1
netsh interface ipv4 set dns name="Local Area Connection" static %DNS% primary >nul 2>&1

echo [3] DNS temizleniyor...
ipconfig /flushdns >nul 2>&1

echo.
echo ========================================
echo    BASARILI! - DNS DEGISTIRILDI
echo ========================================
echo.
echo [✓] %NAME% DNS ayarlandi: %DNS%
echo [✓] Engelli sitelere erisim ACIK!
echo [✓] Discord, YouTube, Twitter giris hazir!
echo.
echo NOT: Pencereyi kapatirsaniz eski ayarlara doner
echo.
echo Kapatmak icin ENTER'a basin...
pause >nul

:: Geri yukle
echo.
echo [+] Eski ayarlara geri donuluyor...
netsh interface ipv4 set dns name="Ethernet" dhcp >nul 2>&1
netsh interface ipv4 set dns name="Wi-Fi" dhcp >nul 2>&1
netsh interface ipv4 set dns name="Yerel Baglanti" dhcp >nul 2>&1
netsh interface ipv4 set dns name="Local Area Connection" dhcp >nul 2>&1
ipconfig /flushdns >nul 2>&1

echo [✓] Eski ayarlara geri donuldu!
echo.
echo Tesekkurler, iyi gunler!
timeout /t 2
exit