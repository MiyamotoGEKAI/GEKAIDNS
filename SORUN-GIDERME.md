# GEKAI DNS Optimizer - SORUN GİDERME KILAVUZU

## 🚨 SORUN: .BAT DOSYASI AÇILMIYOR / HEMEN KAPANIYOR

### Çözüm 1: Yönetici Olarak Çalıştırın
```
1. .bat dosyasına SAĞ TIKLAYIN
2. "Yönetici olarak çalıştır" seçin
3. Gelen uyarıya "Evet" deyin
```

### Çözüm 2: CMD Üzerinden Çalıştırın
```
1. Başlat > CMD yazın
2. CMD'ye SAĞ TIKLAYIN > "Yönetici olarak çalıştır"
3. Dosyanın bulunduğu klasöre gidin:
   cd C:\Users\KullaniciAdiniz\Desktop
4. Dosyayı çalıştırın:
   GEKAI-EN-BASIT.bat
```

### Çözüm 3: PowerShell ile Çalıştırın
```
1. Başlat > PowerShell yazın
2. PowerShell'e SAĞ TIKLAYIN > "Yönetici olarak çalıştır"
3. Komutu çalıştırın:
   Set-ExecutionPolicy RemoteSigned -Scope CurrentUser
4. Dosyayı çalıştırın:
   .\GEKAI-PowerShell-Simple.ps1
```

### Çözüm 4: Antivirüs Engeli
```
1. Antivirüs programını açın
2. GEKAI dosyasını güvenli olarak işaretleyin
3. Veya antivirüsü geçici olarak devre dışı bırakın
4. Dosyayı çalıştırın
5. Antivirüsü tekrar aktif edin
```

## 🔧 EN İYİ ÇALIŞAN DOSYA HANGİSİ?

### Öncelik Sırası:
1. **GEKAI-EN-BASIT.bat** (En basit, en az hata)
2. **GEKAI-PowerShell-Simple.ps1** (Daha güvenilir)
3. **GEKAI-DNS-Turkce.bat** (Özellikli versiyon)

### Neden GEKAI-EN-BASIT.bat?
- En az kod hatası
- En basit mantık
- Hemen çalışır
- Tüm Windows sürümlerinde çalışır

## 🌐 TEST EDİLMİŞ DNS SUNUCULARI

### En Güvenilirler:
```
1.1.1.1    - Cloudflare (En hızlı)
8.8.8.8    - Google (En stabil)
9.9.9.9    - Quad9 (En güvenli)
```

### Alternatifler:
```
208.67.222.222 - OpenDNS (Aile filtresi)
94.140.14.14   - AdGuard (Reklam engelleme)
```

## 📋 ADIM ADIM KULLANIM

### Adım 1: Doğru Dosyayı Seçin
```
Yeni başlayanlar için: GEKAI-EN-BASIT.bat
İleri düzey için:     GEKAI-PowerShell-Simple.ps1
```

### Adım 2: Yönetici Hakları
```
SAĞ TIK > Yönetici olarak çalıştır > Evet
```

### Adım 3: Bekleyin
```
Program otomatik olarak:
- DNS ayarlarını değiştirir
- Engelli sitelere erişimi açar
- Sizi bilgilendirir
```

### Adım 4: Kullanın
```
- Discord'a giriş yapın
- YouTube izleyin
- Twitter kullanın
- Diğer engelli sitelere girin
```

### Adım 5: Bitirin
```
- Programı kapatın (ENTER'a basın)
- Otomatik olarak eski ayarlara döner
```

## 🛠️ MANUEL DNS DEĞİŞTİRME (Alternatif)

Eğer programlar çalışmazsa, manuel değiştirebilirsiniz:

### Windows 10/11:
```
1. Ayarlar > Ağ ve İnternet
2. Wi-Fi veya Ethernet > Özellikler
3. IP ayarlarını düzenle
4. DNS sunucusunu manuel olarak ayarla
5. Tercih edilen DNS: 1.1.1.1
6. Yedek DNS: 8.8.4.4
7. Kaydet
```

### Windows 7/8:
```
1. Denetim Masası > Ağ ve Paylaşım Merkezi
2. Bağlantıyı değiştir
3. Özellikler > IPv4 > Özellikler
4. Aşağıdaki DNS sunucularını kullan
5. Tercih edilen DNS: 1.1.1.1
6. Yedek DNS: 8.8.4.4
7. Tamam
```

## 🔍 SORUNLAR VE ÇÖZÜMLERİ

### Sorun: "Yönetici hakkı gerekli" uyarısı
```
Çözüm: Dosyaya sağ tıklayıp "Yönetici olarak çalıştır" deyin
```

### Sorun: Program çalışıyor ama DNS değişmiyor
```
Çözüm 1: GEKAI-EN-BASIT.bat dosyasını deneyin
Çözüm 2: Manuel DNS değiştirmeyi deneyin
Çözüm 3: Farklı bir ağ bağlantısı seçin
```

### Sorun: İnternet bağlantısı kesiliyor
```
Çözüm 1: Programı kapatın (otomatik düzelir)
Çözüm 2: CMD'yi açıp yazın: ipconfig /flushdns
Çözüm 3: Modemi yeniden başlatın
```

### Sorun: Hala engelli sitelere erişemiyorum
```
Çözüm 1: Tarayıcı önbelleğini temizleyin (Ctrl+F5)
Çözüm 2: Farklı bir DNS deneyin (8.8.8.8)
Çözüm 3: VPN kullanmayı düşünün
```

### Sorun: PowerShell script çalışmıyor
```
Çözüm 1: PowerShell'i yönetici olarak açın
Çözüm 2: Komutu çalıştırın:
        Set-ExecutionPolicy RemoteSigned -Scope CurrentUser
Çözüm 3: Script'i sağ tıklayıp > PowerShell ile çalıştır
```

## 📞 DESTEK

### Hala sorun yaşıyorsanız:
1. **Ekran görüntüsü alın** - Hata mesajını gösterin
2. **Windows sürümünüzü belirtin** - Windows 10/11/7/8
3. **Antivirüs programınızı belirtin** - Hangi program kullanıyorsunuz
4. **Ağ bağlantınızı belirtin** - Wi-Fi mi, Ethernet mi

### En sık çalışan çözüm:
```
GEKAI-EN-BASIT.bat dosyasını yönetici olarak çalıştırın
```

---

**ÖNEMLİ NOT:** Bu programlar geçici DNS değişikliği yapar. 
Bilgisayarı yeniden başlattığınızda her şey normale döner.
Kalıcı bir çözüm için VPN kullanmanız önerilir.