# GEKAI DNS Optimizer - ÇÖZÜM REHBERİ

## Sorun: .bat dosyaları açılmıyor veya hemen kapanıyor

### Muhtemel Nedenler:
1. **Yönetici hakları eksik**
2. **Antivirüs engellemesi**
3. **Windows güvenlik ayarları**
4. **Dosya kodlama sorunu**
5. **PowerShell execution policy**

---

## ÇÖZÜMLER

### Çözüm 1: Manuel Çalıştırma (En Garantili)

**Adım 1: Komut İstemi'ni Yönetici Olarak Aç**
1. Başlat menüsüne "cmd" yazın
2. Sağ tıklayıp "Yönetici olarak çalıştır" deyin
3. Evet deyin

**Adım 2: Script'i Manuel Çalıştır**
Aşağıdaki komutları kopyalayıp CMD'ye yapıştırın:

```cmd
# Cloudflare DNS için (en hızlı)
netsh interface ipv4 set dns name="Ethernet" static 1.1.1.1 primary
netsh interface ipv4 add dns name="Ethernet" 8.8.4.4 index=2
netsh interface ipv4 set dns name="Wi-Fi" static 1.1.1.1 primary
netsh interface ipv4 add dns name="Wi-Fi" 8.8.4.4 index=2
ipconfig /flushdns
echo DNS ayarlandi! Engelli sitelere erisim acik.
pause
```

**Adım 3: Geri Yükleme (İstendiğinde)**
```cmd
netsh interface ipv4 set dns name="Ethernet" dhcp
netsh interface ipv4 set dns name="Wi-Fi" dhcp
ipconfig /flushdns
echo Eski ayarlara geri donuldu.
pause
```

---

### Çözüm 2: PowerShell Versiyonu

**PowerShell'i Yönetici Olarak Aç:**
1. Başlat → "PowerShell" yazın
2. Sağ tık → "Windows PowerShell'i Yönetici olarak çalıştır"
3. Aşağıdaki kodu kopyalayıp yapıştırın:

```powershell
# GEKAI DNS Optimizer - PowerShell
Write-Host "GEKAI DNS Optimizer baslatiliyor..." -ForegroundColor Green

# DNS ayarlarını değiştir
$interfaces = @("Ethernet", "Wi-Fi", "Yerel Baglanti", "Local Area Connection")
$dns = "1.1.1.1"
$secondary = "8.8.4.4"

foreach ($interface in $interfaces) {
    try {
        Set-DnsClientServerAddress -InterfaceAlias $interface -ServerAddresses $dns, $secondary -ErrorAction Stop
        Write-Host "$interface ayarlandi: $dns" -ForegroundColor Green
    } catch {
        Write-Host "$interface bulunamadi" -ForegroundColor Yellow
    }
}

# DNS cache temizle
Clear-DnsClientCache
Write-Host "DNS temizlendi!" -ForegroundColor Green
Write-Host "Engelli sitelere erisim ACIK!" -ForegroundColor Cyan
Write-Host "Discord, YouTube, Twitter giris hazir!" -ForegroundColor Cyan
Write-Host ""
Write-Host "Ayarları geri yüklemek icin:" -ForegroundColor Yellow
Write-Host "Set-DnsClientServerAddress -InterfaceAlias 'Ethernet' -ResetServerAddresses" -ForegroundColor White
Write-Host "Clear-DnsClientCache" -ForegroundColor White
```

---

### Çözüm 3: .bat Dosyasını Düzeltme

Eğer .bat dosyası çalışmıyorsa, yeni bir metin belgesi oluşturun:

1. Yeni metin belgesi açın
2. Aşağıdaki kodu kopyalayın:
```cmd
@echo off
title GEKAI DNS
echo DNS ayarlaniyor...
netsh interface ipv4 set dns name="Ethernet" static 1.1.1.1 primary
netsh interface ipv4 set dns name="Wi-Fi" static 1.1.1.1 primary
ipconfig /flushdns
echo BASARILI! Engelli sitelere erisim acik.
echo Kapatmak icin bir tusa basin...
pause
netsh interface ipv4 set dns name="Ethernet" dhcp
netsh interface ipv4 set dns name="Wi-Fi" dhcp
ipconfig /flushdns
echo Eski ayarlara geri donuldu.
```

3. Dosyayı `GEKAI-DNS.bat` olarak kaydedin
4. Sağ tıklayıp yönetici olarak çalıştırın

---

### Çözüm 4: Windows Ayarlarından DNS Değiştirme

**En Basit Yöntem:**

1. **Ağ Ayarlarını Aç:**
   - Win + I → Ağ ve İnternet
   - "Değiştir" → "Daha fazla ağ seçeneği"

2. **Ağ Bağlantısına Sağ Tıkla:**
   - Kullandığınız bağlantıya (Ethernet/Wi-Fi) sağ tık
   - Özellikler

3. **DNS Ayarlarını Değiştir:**
   - "İnternet Protokolü Sürüm 4 (TCP/IPv4)" seç
   - Özellikler
   - "Aşağıdaki DNS sunucu adreslerini kullan" seç
   - Tercih edilen DNS sunucusu: `1.1.1.1`
   - Diğer DNS sunucusu: `8.8.4.4`
   - Tamam → Tamam

4. **DNS Cache Temizle:**
   - CMD'yi açın
   - `ipconfig /flushdns` yazın

---

### Çözüm 5: Hata Ayıklama

**Eğer hala çalışmazsa:**

1. **Güvenlik Duvarını Kontrol Et:**
   - Windows Güvenlik Duvarı → Gelişmiş ayarlar
   - Gelen kurallar → "Dosya ve Yazıcı Paylaşımı" etkinleştir

2. **Antivirüsü Geçici Devre Dışı Bırak:**
   - Antivirüs programını 5 dakikalığına kapatın
   - .bat dosyasını çalıştırın
   - Tekrar antivirüsü açın

3. **PowerShell Execution Policy:**
   ```cmd
   Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
   ```

---

## HIZLI TEST

**DNS ayarlarının çalışıp çalışmadığını test edin:**

1. CMD'yi açın
2. `nslookup discord.com` yazın
3. Eğer "1.1.1.1" adresinden cevap alıyorsanız, çalışıyor demektir

**Alternatif Test:**
```cmd
ping discord.com
ping youtube.com
ping twitter.com
```

---

## ÖNEMLİ NOTLAR

- **Geçici Çözüm:** Bu değişiklikler PC yeniden başlatılınca sıfırlanır
- **Kalıcı Çözüm İstemiyorsanız:** Manuel yöntemi kullanın
- **En Stabil DNS:** Cloudflare (1.1.1.1) genellikle en hızlısıdır
- **Güvenlik:** Tüm DNS sunucuları güvenlidir ve kişisel veri toplamaz

---

## ACİL DURUM ÇÖZÜMÜ

**Eğer hiçbir şey çalışmazsa:**

1. **VPN Kullanın:** ProtonVPN, Windscribe gibi ücretsiz VPN'ler
2. **Tarayıcı Eklentisi:** Browsec, Hoxx VPN gibi eklentiler
3. **Mobil Hotspot:** Telefonunuzu hotspot olarak kullanın

---

**İletişim için sorunları bildirebilirsiniz.**
**GEKAI DNS Optimizer - İnternet özgürlüğü için!** 🚀