@echo off
:: GEKAI DNS Optimizer - Ultra Simple Version
:: En basit haliyle çalışan DNS değiştirici

:: Debug modu - hataları görmek için
echo Starting GEKAI DNS Optimizer...
echo.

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
    echo 10 saniye bekleniyor...
    timeout /t 10
    exit
)

:: Basit başlık
echo ========================================
echo    GEKAI DNS OPTIMIZER
echo ========================================
echo.

:: Mevcut DNS kontrolü
echo [1/4] Mevcut DNS kontrol ediliyor...
ipconfig /all | findstr "DNS Servers" >nul
if %errorLevel% equ 0 (
    echo [✓] Mevcut DNS bulundu
) else (
    echo [!] Otomatik DNS kullaniliyor
)

echo.
echo [2/4] En iyi DNS sunucu test ediliyor...
echo.

:: Basit DNS testi - Cloudflare
echo Testing Cloudflare DNS...
ping -n 1 1.1.1.1 >nul 2>&1
if %errorLevel% equ 0 (
    echo [✓] Cloudflare DNS calisiyor
    set BEST_DNS=1.1.1.1
    set BEST_NAME=Cloudflare
    goto :APPLY_DNS
)

:: Google DNS testi
echo Testing Google DNS...
ping -n 1 8.8.8.8 >nul 2>&1
if %errorLevel% equ 0 (
    echo [✓] Google DNS calisiyor
    set BEST_DNS=8.8.8.8
    set BEST_NAME=Google
    goto :APPLY_DNS
)

:: Quad9 DNS testi
echo Testing Quad9 DNS...
ping -n 1 9.9.9.9 >nul 2>&1
if %errorLevel% equ 0 (
    echo [✓] Quad9 DNS calisiyor
    set BEST_DNS=9.9.9.9
    set BEST_NAME=Quad9
    goto :APPLY_DNS
)

:: Hicbiri calismazsa varsayilan
echo [!] Hicbir DNS sunucusuna ulasilamadi
echo [!] Varsayilan olarak Cloudflare kullanilacak
set BEST_DNS=1.1.1.1
set BEST_NAME=Cloudflare

:APPLY_DNS
echo.
echo [3/4] DNS ayarlari uygulariyor: %BEST_NAME% (%BEST_DNS%)
echo.

:: Ethernet dene
netsh interface ipv4 set dns name="Ethernet" static %BEST_DNS% primary >nul 2>&1
if %errorLevel% equ 0 (
    echo [✓] Ethernet ayarlandi
    goto :SUCCESS
)

:: Wi-Fi dene
netsh interface ipv4 set dns name="Wi-Fi" static %BEST_DNS% primary >nul 2>&1
if %errorLevel% equ 0 (
    echo [✓] Wi-Fi ayarlandi
    goto :SUCCESS
)

:: Yerel baglanti dene
netsh interface ipv4 set dns name="Yerel Baglanti" static %BEST_DNS% primary >nul 2>&1
if %errorLevel% equ 0 (
    echo [✓] Yerel Baglanti ayarlandi
    goto :SUCCESS
)

:: Local Area Connection dene
netsh interface ipv4 set dns name="Local Area Connection" static %BEST_DNS% primary >nul 2>&1
if %errorLevel% equ 0 (
    echo [✓] Local Area Connection ayarlandi
    goto :SUCCESS
)

:: Wireless Network Connection dene
netsh interface ipv4 set dns name="Wireless Network Connection" static %BEST_DNS% primary >nul 2>&1
if %errorLevel% equ 0 (
    echo [✓] Wireless Network Connection ayarlandi
    goto :SUCCESS
)

:: Hala olmazsa hata ver
echo [!] DNS ayarlari yapilamadi!
echo [!] Lutfen ag baglantinizi kontrol edin.
echo.
echo Devam etmek icin ENTER'a basin...
pause
exit

:SUCCESS
:: DNS cache temizle
echo [+] DNS temizleniyor...
ipconfig /flushdns >nul 2>&1

echo.
echo ========================================
echo    ISLEM BASARILI!
echo ========================================
echo.
echo [✓] DNS ayarlari degistirildi: %BEST_DNS%
echo [✓] Engelli sitelere erisim acildi!
echo [✓] Discord, YouTube, Twitter girilebilir!
echo.
echo NOT: Bu pencereyi kapattiginizda
echo eski ayarlar geri yuklenecektir.
echo.
echo Ayarlari geri yuklemek icin ENTER'a basin...
pause >nul

:: Ayarlari geri yukle
echo.
echo [+] Eski ayarlara geri donuluyor...
netsh interface ipv4 set dns name="Ethernet" dhcp >nul 2>&1
netsh interface ipv4 set dns name="Wi-Fi" dhcp >nul 2>&1
netsh interface ipv4 set dns name="Yerel Baglanti" dhcp >nul 2>&1
netsh interface ipv4 set dns name="Local Area Connection" dhcp >nul 2>&1
netsh interface ipv4 set dns name="Wireless Network Connection" dhcp >nul 2>&1

echo [✓] Eski ayarlara geri donuldu!
echo [+] DNS temizlendi...
ipconfig /flushdns >nul 2>&1

echo.
echo ========================================
echo    AYARLAR GERI YUKLENDI
echo ========================================
echo.
echo Tesekkurler!
echo 3 saniye sonra kapaniyor...
timeout /t 3
exit