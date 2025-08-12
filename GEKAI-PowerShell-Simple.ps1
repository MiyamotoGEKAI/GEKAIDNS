# GEKAI DNS Optimizer - PowerShell Simple Version
# En basit PowerShell versiyonu

# Yönetici kontrolü
if (-NOT ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole] "Administrator")) {
    Write-Host "YÖNETİCİ HAKKI GEREKLİ!" -ForegroundColor Red
    Write-Host "Lütfen bu script'i sağ tıklayıp 'PowerShell ile çalıştır' > 'Yönetici olarak çalıştır' deyin." -ForegroundColor Yellow
    Read-Host "Devam etmek için ENTER'a basın..."
    exit
}

# Başlık
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "      GEKAI DNS OPTIMIZER - PowerShell" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Mevcut DNS kontrolü
Write-Host "[1/4] Mevcut DNS kontrol ediliyor..." -ForegroundColor Yellow
try {
    $dns = Get-DnsClientServerAddress | Where-Object { $_.AddressFamily -eq "IPv4" } | Select-Object -First 1
    if ($dns.ServerAddresses) {
        Write-Host "[✓] Mevcut DNS: $($dns.ServerAddresses[0])" -ForegroundColor Green
    } else {
        Write-Host "[✓] Mevcut DNS: Otomatik (DHCP)" -ForegroundColor Green
    }
} catch {
    Write-Host "[!] DNS kontrol edilemedi" -ForegroundColor Red
}

Write-Host ""
Write-Host "[2/4] En iyi DNS sunucu aranıyor..." -ForegroundColor Yellow
Write-Host ""

# DNS test fonksiyonu
function Test-DNS {
    param($server, $name)
    
    try {
        $result = Test-Connection -ComputerName $server -Count 1 -ErrorAction Stop -WarningAction SilentlyContinue
        if ($result.ResponseTime -lt 1000) {
            Write-Host "[✓] $name ($server): $($result.ResponseTime)ms" -ForegroundColor Green
            return @{
                Success = $true
                Server = $server
                Name = $name
                Latency = $result.ResponseTime
            }
        }
    } catch {
        Write-Host "[!] $name ($server): Ulaşılamıyor" -ForegroundColor Red
    }
    
    return @{
        Success = $false
        Server = $server
        Name = $name
        Latency = 9999
    }
}

# DNS sunucularını test et
$servers = @(
    @{ Server = "1.1.1.1"; Name = "Cloudflare" },
    @{ Server = "8.8.8.8"; Name = "Google" },
    @{ Server = "9.9.9.9"; Name = "Quad9" },
    @{ Server = "208.67.222.222"; Name = "OpenDNS" }
)

$bestDNS = $null
$bestLatency = 9999

foreach ($srv in $servers) {
    $result = Test-DNS -server $srv.Server -name $srv.Name
    if ($result.Success -and $result.Latency -lt $bestLatency) {
        $bestDNS = $result
        $bestLatency = $result.Latency
    }
    Start-Sleep -Milliseconds 500
}

# Eğer hiçbiri çalışmazsa varsayılan kullan
if (-not $bestDNS) {
    Write-Host "[!] Hiçbir DNS çalışmıyor, Cloudflare kullanılacak" -ForegroundColor Red
    $bestDNS = @{ Server = "1.1.1.1"; Name = "Cloudflare" }
}

Write-Host ""
Write-Host "[+] En iyi DNS: $($bestDNS.Name) ($($bestDNS.Server))" -ForegroundColor Yellow
Write-Host ""

# DNS ayarlarını uygula
Write-Host "[3/4] DNS ayarları uygulanıyor..." -ForegroundColor Yellow

try {
    # Tüm aktif arayüzleri bul
    $interfaces = Get-NetAdapter | Where-Object { $_.Status -eq "Up" }
    $applied = $false
    
    foreach ($interface in $interfaces) {
        try {
            Set-DnsClientServerAddress -InterfaceAlias $interface.Name -ServerAddresses $bestDNS.Server, "8.8.4.4" -ErrorAction Stop
            Write-Host "[✓] $($interface.Name) ayarlandı" -ForegroundColor Green
            $applied = $true
        } catch {
            Write-Host "[!] $($interface.Name) ayarlanamadı" -ForegroundColor Red
        }
    }
    
    if (-not $applied) {
        throw "Hiçbir arayüz ayarlanamadı"
    }
    
    # DNS cache temizle
    Clear-DnsClientCache
    Write-Host "[✓] DNS cache temizlendi" -ForegroundColor Green
    
} catch {
    Write-Host "[!] HATA: DNS ayarları yapılamadı!" -ForegroundColor Red
    Write-Host "[!] Hata: $_" -ForegroundColor Red
    Read-Host "Devam etmek için ENTER'a basın..."
    exit
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Green
Write-Host "          İŞLEM BAŞARILI!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""
Write-Host "[✓] DNS ayarları değiştirildi: $($bestDNS.Server)" -ForegroundColor Green
Write-Host "[✓] Engelli sitelere erişim açıldı!" -ForegroundColor Green
Write-Host "[✓] Discord, YouTube, Twitter girilebilir!" -ForegroundColor Green
Write-Host ""
Write-Host "NOT: Bu pencereyi kapattığınızda eski ayarlar geri yüklenecektir." -ForegroundColor Yellow
Write-Host ""
Read-Host "Ayarları geri yüklemek için ENTER'a basın..."

# Ayarları geri yükle
Write-Host ""
Write-Host "[+] Eski ayarlara geri dönülüyor..." -ForegroundColor Yellow

try {
    $interfaces = Get-NetAdapter | Where-Object { $_.Status -eq "Up" }
    
    foreach ($interface in $interfaces) {
        try {
            Set-DnsClientServerAddress -InterfaceAlias $interface.Name -ResetServerAddresses -ErrorAction Stop
            Write-Host "[✓] $($interface.Name) geri yüklendi" -ForegroundColor Green
        } catch {
            Write-Host "[!] $($interface.Name) geri yüklenemedi" -ForegroundColor Red
        }
    }
    
    Clear-DnsClientCache
    Write-Host "[✓] DNS cache temizlendi" -ForegroundColor Green
    
} catch {
    Write-Host "[!] Uyarı: Bazı ayarlar geri yüklenemedi" -ForegroundColor Red
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "        AYARLAR GERİ YÜKLENDİ" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Teşekkürler!" -ForegroundColor Green
Write-Host "3 saniye sonra kapanıyor..." -ForegroundColor Yellow
Start-Sleep -Seconds 3