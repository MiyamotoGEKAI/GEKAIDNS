# GEKAI DNS Optimizer - PowerShell Background Version
# Arka planda çalışan sistem tepsisi sürümü

# Admin kontrolü
if (-NOT ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole] "Administrator")) {
    Write-Host "Yönetici hakları gereklidir!" -ForegroundColor Red
    Write-Host "Lütfen bu script'i yönetici olarak çalıştırın." -ForegroundColor Yellow
    Start-Sleep -Seconds 3
    exit
}

# Global değişkenler
$global:OriginalDNS = $null
$global:CurrentDNS = $null
$global:BackupFile = "$env:TEMP\gekai_dns_backup.txt"
$global:ActiveInterface = $null
$global:IsOptimized = $false

# Load Windows Forms for tray icon
Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

# DNS sunucuları
$DNSServers = @{
    "1.1.1.1" = "Cloudflare"
    "8.8.8.8" = "Google"
    "9.9.9.9" = "Quad9"
    "208.67.222.222" = "OpenDNS"
    "94.140.14.14" = "AdGuard"
    "185.228.168.9" = "CleanBrowsing"
}

# Mevcut DNS ayarlarını yedekle
function Backup-DNS {
    Write-Host "[+] Mevcut DNS ayarları yedekleniyor..." -ForegroundColor Cyan
    
    $interfaces = Get-NetAdapter | Where-Object { $_.Status -eq "Up" }
    $global:ActiveInterface = $interfaces[0].Name
    
    $dnsServers = Get-DnsClientServerAddress -InterfaceAlias $global:ActiveInterface -AddressFamily IPv4
    if ($dnsServers.ServerAddresses) {
        $global:OriginalDNS = $dnsServers.ServerAddresses[0]
    } else {
        $global:OriginalDNS = "DHCP"
    }
    
    # Yedek dosyasına yaz
    @"
Interface: $global:ActiveInterface
DNS: $global:OriginalDNS
Date: $(Get-Date)
"@ | Out-File -FilePath $global:BackupFile -Force
    
    Write-Host "[✓] Yedeklendi: $global:OriginalDNS" -ForegroundColor Green
}

# DNS sunucusu test et
function Test-DNSServer {
    param($server)
    
    try {
        $ping = Test-Connection -ComputerName $server -Count 2 -ErrorAction Stop
        $latency = [math]::Round($ping.ResponseTime.Average, 0)
        
        # DNS çözümleme testi
        $resolve = Resolve-DnsName -Name "google.com" -Server $server -ErrorAction SilentlyContinue
        if ($resolve) {
            return @{
                Success = $true
                Latency = $latency
                Server = $server
            }
        }
    } catch {
        # Hata durumunda nslookup dene
        try {
            $nslookup = nslookup google.com $server 2>$null
            if ($nslookup -match "Address:") {
                return @{
                    Success = $true
                    Latency = 999
                    Server = $server
                }
            }
        } catch {}
    }
    
    return @{
        Success = $false
        Latency = 9999
        Server = $server
    }
}

# En iyi DNS sunucusunu bul
function Find-BestDNS {
    Write-Host "[+] En hızlı DNS sunucu aranıyor..." -ForegroundColor Cyan
    
    $bestDNS = $null
    $bestLatency = 9999
    $results = @()
    
    foreach ($server in $DNSServers.Keys) {
        $name = $DNSServers[$server]
        $result = Test-DNSServer -server $server
        
        if ($result.Success -and $result.Latency -lt $bestLatency) {
            $bestDNS = $server
            $bestLatency = $result.Latency
        }
        
        if ($result.Success) {
            $status = "[✓]"
            $color = "Green"
        } else {
            $status = "[!]"
            $color = "Red"
        }
        
        Write-Host "   $status $name ($server): $($result.Latency)ms" -ForegroundColor $color
        $results += $result
    }
    
    return @{
        BestDNS = $bestDNS
        BestLatency = $bestLatency
        Results = $results
    }
}

# DNS ayarlarını uygula
function Apply-DNS {
    param($primaryDNS, $secondaryDNS = "8.8.4.4")
    
    Write-Host "[+] DNS ayarları uygulanıyor..." -ForegroundColor Cyan
    
    try {
        Set-DnsClientServerAddress -InterfaceAlias $global:ActiveInterface -ServerAddresses $primaryDNS, $secondaryDNS -ErrorAction Stop
        Clear-DnsClientCache
        
        $global:CurrentDNS = $primaryDNS
        $global:IsOptimized = $true
        
        Write-Host "[✓] DNS ayarları uygulandı: $primaryDNS" -ForegroundColor Green
        return $true
    } catch {
        Write-Host "[!] DNS ayarları uygulanamadı: $_" -ForegroundColor Red
        return $false
    }
}

# DNS ayarlarını geri yükle
function Restore-DNS {
    Write-Host "[+] Eski DNS ayarları geri yükleniyor..." -ForegroundColor Cyan
    
    try {
        if ($global:OriginalDNS -eq "DHCP") {
            Set-DnsClientServerAddress -InterfaceAlias $global:ActiveInterface -ResetServerAddresses -ErrorAction Stop
        } else {
            Set-DnsClientServerAddress -InterfaceAlias $global:ActiveInterface -ServerAddresses $global:OriginalDNS -ErrorAction Stop
        }
        
        Clear-DnsClientCache
        $global:IsOptimized = $false
        
        Write-Host "[✓] DNS ayarları geri yüklendi: $global:OriginalDNS" -ForegroundColor Green
    } catch {
        Write-Host "[!] DNS ayarları geri yüklenemedi: $_" -ForegroundColor Red
    }
    
    # Yedek dosyasını sil
    if (Test-Path $global:BackupFile) {
        Remove-Item $global:BackupFile -Force
    }
}

# Sistem tepsisi oluştur
function Create-TrayIcon {
    # Icon oluştur
    $icon = [System.Drawing.Icon]::ExtractAssociatedIcon((Get-Process -Id $pid).Path)
    
    # Context menu
    $contextMenu = New-Object System.Windows.Forms.ContextMenuStrip
    
    # Menu items
    $statusItem = New-Object System.Windows.Forms.ToolStripMenuItem
    $statusItem.Text = "Status: Checking..."
    $statusItem.Enabled = $false
    
    $optimizeItem = New-Object System.Windows.Forms.ToolStripMenuItem
    $optimizeItem.Text = "Optimize DNS"
    $optimizeItem.Add_Click({
        if (-not $global:IsOptimized) {
            Optimize-DNS
            Update-TrayStatus
        }
    })
    
    $restoreItem = New-Object System.Windows.Forms.ToolStripMenuItem
    $restoreItem.Text = "Restore Original DNS"
    $restoreItem.Add_Click({
        if ($global:IsOptimized) {
            Restore-DNS
            Update-TrayStatus
        }
    })
    
    $separator = New-Object System.Windows.Forms.ToolStripSeparator
    
    $exitItem = New-Object System.Windows.Forms.ToolStripMenuItem
    $exitItem.Text = "Exit"
    $exitItem.Add_Click({
        if ($global:IsOptimized) {
            Restore-DNS
        }
        $form.Close()
        [System.Windows.Forms.Application]::Exit()
    })
    
    # Menu items ekle
    $contextMenu.Items.AddRange(@($statusItem, $optimizeItem, $restoreItem, $separator, $exitItem))
    
    # NotifyIcon
    $notifyIcon = New-Object System.Windows.Forms.NotifyIcon
    $notifyIcon.Icon = $icon
    $notifyIcon.ContextMenuStrip = $contextMenu
    $notifyIcon.Text = "GEKAI DNS Optimizer"
    $notifyIcon.Visible = $true
    
    # Balloon tip
    $notifyIcon.ShowBalloonTip(3000, "GEKAI DNS Optimizer", "DNS Optimizer is running in background", [System.Windows.Forms.ToolTipIcon]::Info)
    
    return @{
        NotifyIcon = $notifyIcon
        StatusItem = $statusItem
        OptimizeItem = $optimizeItem
        RestoreItem = $restoreItem
    }
}

# Tray durumunu güncelle
function Update-TrayStatus {
    if ($global:IsOptimized) {
        $tray.StatusItem.Text = "Status: Optimized ($global:CurrentDNS)"
        $tray.OptimizeItem.Enabled = $false
        $tray.RestoreItem.Enabled = $true
    } else {
        $tray.StatusItem.Text = "Status: Normal ($global:OriginalDNS)"
        $tray.OptimizeItem.Enabled = $true
        $tray.RestoreItem.Enabled = $false
    }
}

# DNS optimizasyonu
function Optimize-DNS {
    Write-Host "`n========================================" -ForegroundColor Cyan
    Write-Host "    GEKAI DNS OPTIMIZER - POWERSHELL" -ForegroundColor Cyan
    Write-Host "========================================" -ForegroundColor Cyan
    
    Backup-DNS
    
    $best = Find-BestDNS
    
    Write-Host "`n[+] En iyi DNS: $($best.BestDNS) ($($best.BestLatency)ms)" -ForegroundColor Yellow
    
    if ($best.BestDNS) {
        $success = Apply-DNS -primaryDNS $best.BestDNS
        
        if ($success) {
            Write-Host "`n[✓] Optimizasyon tamamlandı!" -ForegroundColor Green
            Write-Host "[✓] Engelli sitelere erişim açıldı!" -ForegroundColor Green
            
            # Test bağlantı
            Write-Host "`n[+] Bağlantı testi..." -ForegroundColor Cyan
            $testSites = @("discord.com", "google.com", "youtube.com")
            
            foreach ($site in $testSites) {
                $test = Test-Connection -ComputerName $site -Count 1 -ErrorAction SilentlyContinue
                if ($test) {
                    Write-Host "   [✓] $site: Erişilebilir" -ForegroundColor Green
                } else {
                    Write-Host "   [!] $site: Engelli" -ForegroundColor Red
                }
            }
        }
    } else {
        Write-Host "[!] Hiçbir DNS sunucusuna ulaşılamadı!" -ForegroundColor Red
    }
}

# Ana program
Write-Host "GEKAI DNS Optimizer - PowerShell Sürümü" -ForegroundColor Cyan
Write-Host "Arka planda çalışacak sistem tepsisi sürümü" -ForegroundColor Yellow
Write-Host ""

# Form oluştur
$form = New-Object System.Windows.Forms.Form
$form.WindowState = "Minimized"
$form.ShowInTaskbar = $false
$form.FormBorderStyle = "FixedToolWindow"
$form.ClientSize = New-Object System.Drawing.Size(0, 0)
$form.StartPosition = "CenterScreen"
$form.Text = "GEKAI DNS Optimizer"

# Tray icon oluştur
$global:tray = Create-TrayIcon

# Başlangıçta otomatik optimize et
Backup-DNS
Optimize-DNS
Update-TrayStatus

# Form göster ve çalıştır
$form.Add_Shown({ $form.Activate() })
[void]$form.ShowDialog()

# Temizlik
if ($tray.NotifyIcon) {
    $tray.NotifyIcon.Dispose()
}