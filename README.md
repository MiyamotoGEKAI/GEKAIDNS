# GEKAI DNS Optimizer

<div align="center">
  <img src="https://img.shields.io/badge/Version-2.0-blue?style=for-the-badge&logo=windows&logoColor=white" alt="Version">
  <img src="https://img.shields.io/badge/Windows-0078D4?style=for-the-badge&logo=windows&logoColor=white" alt="Windows">
  <img src="https://img.shields.io/badge/License-MIT-green?style=for-the-badge" alt="License">
  <img src="https://img.shields.io/badge/Status-Active-brightgreen?style=for-the-badge" alt="Status">
</div>

<div align="center">
  <h3>🚀 GEKAI Tarzı DNS Yönetim Aracı</h3>
  <p>Tek tıkla engelli sitelere erişim - Discord, YouTube, Twitter ve daha fazlası!</p>
</div>

---

## 📋 İçindekiler

- [Hakkında](#hakkında)
- [Özellikler](#özellikler)
- [Kurulum](#kurulum)
- [Kullanım](#kullanım)
- [Dosyalar](#dosyalar)
- [Ekran Görüntüleri](#ekran-görüntüleri)
- [Sistem Gereksinimleri](#sistem-gereksinimleri)
- [Sorun Giderme](#sorun-giderme)
- [Katkıda Bulunma](#katkıda-bulunma)
- [Lisans](#lisans)
- [İletişim](#iletişim)

---

## 🎯 Hakkında

**GEKAI DNS Optimizer**, Türkiye'de ve diğer ülkelerde engellenen web sitelerine erişim sağlamak için geliştirilmiş, 

### 🏢 Geliştirici

Bu proje **GEKAI** tarafından geliştirilmiştir. GEKAI, yapay zeka ve yazılım çözümleri konusunda uzmanlaşmış bir teknoloji şirketidir.

---

## ✨ Özellikler

### 🚀 Temel Özellikler
- ✅ **Tek tıkla çalışma** - Sadece çalıştır, otomatik her şeyi yapsın
- ✅ **Otomatik DNS bulma** - En hızlı DNS sunucusunu otomatik tespit eder
- ✅ **Engelli sitelere erişim** - Discord, YouTube, Twitter, Instagram ve daha fazlası
- ✅ **Otomatik geri yükleme** - Program kapatılınca eski ayarlara döner
- ✅ **Yönetici desteği** - Tüm Windows sürümlerinde çalışır

### 🔧 Teknik Özellikler
- ✅ **Çoklu DNS desteği** - Cloudflare, Google, Quad9, OpenDNS, AdGuard
- ✅ **Birden fazla arayüz** - Ethernet, Wi-Fi, Local Area Connection desteği
- ✅ **Hata toleransı** - Bir DNS çalışmazsa alternatif kullanır
- ✅ **DNS cache temizleme** - Optimizasyon sonrası cache temizler
- ✅ **Güvenli DNS** - Sadece güvenilir ve kamuoyunca kabul görmüş sunucular

### 🛡️ Güvenlik Özellikleri
- ✅ **Kalıcı değil** - PC yeniden başlatınca düzelir
- ✅ **Veri toplamaz** - Kişisel verilerinizi kaydetmez
- ✅ **Açık kaynak** - Kodlar şeffaf, inceleme yapabilirsiniz
- ✅ **Geri yükleme garantisi** - Her zaman eski ayarlara döner

---

## 📥 Kurulum

### Adım 1: Dosyayı İndirin
```bash
# En basit versiyonu indir (önerilen)
curl -o GEKAI-EN-BASIT.bat https://github.com/MiyamotoGEKAI/GEKAIDNS.git/main/GEKAI-EN-BASIT.bat

# Veya tüm repoyu klonlayın
git clone https://github.com/MiyamotoGEKAI/GEKAIDNS.git
```

### Adım 2: Yönetici Olarak Çalıştırın
1. İndirilen `.bat` dosyasına **sağ tıklayın**
2. **"Yönetici olarak çalıştır"** seçeneğini seçin
3. Gelen UAC uyarısına **"Evet"** deyin

### Adım 3: İşlemi Tamamlayın
- Program otomatik olarak en iyi DNS sunucusunu bulacak
- Ayarları uygulayacak
- Engelli sitelere erişimi açacak

---

## 🎮 Kullanım

### Temel Kullanım
```bash
# 1. Dosyayı yönetici olarak çalıştır
GEKAI-EN-BASIT.bat

# 2. İşlemin bitmesini bekle
# 3. Engelli sitelere erişim keyfini çıkar!
```

### Gelişmiş Kullanım
```powershell
# PowerShell versiyonu için
Set-ExecutionPolicy RemoteSigned -Scope CurrentUser
.\GEKAI-PowerShell-Simple.ps1
```

### Manuel DNS Değiştirme (Alternatif)
```cmd
# Cloudflare DNS
netsh interface ipv4 set dns name="Ethernet" static 1.1.1.1 primary
netsh interface ipv4 add dns name="Ethernet" 8.8.4.4 index=2
ipconfig /flushdns

# Geri yükleme
netsh interface ipv4 set dns name="Ethernet" dhcp
```

---

## 📁 Dosyalar

| Dosya | Açıklama | Önerilen Kullanım |
|------|----------|------------------|
| **`GEKAI-EN-BASIT.bat`** | En basit versiyon | 🌟 **Tüm kullanıcılar için** |
| **`GEKAI-One-Click.bat`** | Tek tıkla versiyon | ⚡ Hızlı çözüm için |
| **`GEKAI-Ultra-Simple.bat`** | Ultra basit versiyon | 🔧 Sorun yaşayanlar için |
| **`GEKAI-DNS-Turkce.bat`** | Türkçe arayüzlü | 🇹🇷 Türk kullanıcılar için |
| **`GEKAI-PowerShell-Simple.ps1`** | PowerShell versiyonu | 💻 İleri düzey kullanıcılar |
| **`GEKAI-DNS-Optimizer-Pro.bat`** | Pro versiyon | 🚀 Gelişmiş özellikler |

### Hangi Dosyayı Seçmeliyim?

#### 🌟 **Yeni Başlayanlar İçin: `GEKAI-EN-BASIT.bat`**
- En basit ve en az hata veren versiyon
- Hiçbir teknik bilgi gerektirmez
- Tüm Windows sürümlerinde çalışır

#### ⚡ **Hızlı Çözüm İsteyenler İçin: `GEKAI-One-Click.bat`**
- Sadece çalıştır, bitir
- Minimum kullanıcı etkileşimi
- Otomatik her şeyi yapar

#### 💻 **İleri Düzey Kullanıcılar İçin: `GEKAI-PowerShell-Simple.ps1`**
- Daha güvenilir ve detaylı
- PowerShell'in gücünü kullanır
- Daha iyi hata yönetimi

---

## 📸 Ekran Görüntüleri

### Program Çalışırken
```
========================================
      GEKAI DNS OPTIMIZER v2.0
========================================

[1] En hızlı DNS aranıyor...
[✓] Cloudflare DNS secildi

[2] DNS ayarlari uygulari: Cloudflare (1.1.1.1)
[3] DNS temizleniyor...

========================================
    BASARILI! - DNS DEGISTIRILDI
========================================

[✓] Cloudflare DNS ayarlandi: 1.1.1.1
[✓] Engelli sitelere erisim ACIK!
[✓] Discord, YouTube, Twitter giris hazir!

NOT: Pencereyi kapatirsaniz eski ayarlara doner
```

### Test Sonuçları
```
Testing Cloudflare (1.1.1.1)...
[✓] Cloudflare: 15ms

Testing Google (8.8.8.8)...
[✓] Google: 22ms

Testing Quad9 (9.9.9.9)...
[✓] Quad9: 28ms

[+] En iyi DNS: Cloudflare (1.1.1.1) - 15ms
```

---

## 💻 Sistem Gereksinimleri

### Minimum Gereksinimler
- **İşletim Sistemi:** Windows 7/8/10/11 (32-bit veya 64-bit)
- **RAM:** 512 MB
- **Depolama:** 1 MB
- **İnternet:** Aktif internet bağlantısı
- **Haklar:** Yönetici hakları

### Önerilen Gereksinimler
- **İşletim Sistemi:** Windows 10/11
- **RAM:** 2 GB+
- **.NET Framework:** 4.5+ (PowerShell versiyonu için)
- **PowerShell:** 5.0+ (PowerShell versiyonu için)

---

## 🔧 Sorun Giderme

### Yaygın Sorunlar ve Çözümleri

#### Sorun: ".bat dosyası açılmıyor veya hemen kapanıyor"
```bash
Çözüm 1: Sağ tıklayıp "Yönetici olarak çalıştır"
Çözüm 2: CMD'yi yönetici olarak açıp dosyayı çalıştır
Çözüm 3: Antivirüsü geçici olarak devre dışı bırak
```

#### Sorun: "Yönetici hakkı gerekli" uyarısı
```bash
Çözüm: Dosyaya sağ tıklayıp "Yönetici olarak çalıştır" deyin
```

#### Sorun: DNS ayarları değişmiyor
```bash
Çözüm 1: Farklı bir .bat dosyasını deneyin
Çözüm 2: Manuel DNS değiştirmeyi deneyin
Çözüm 3: PowerShell versiyonunu kullanın
```

#### Sorun: İnternet bağlantısı kesiliyor
```bash
Çözüm 1: Programı kapatın (otomatik düzelir)
Çözüm 2: CMD'ye yazın: ipconfig /flushdns
Çözüm 3: Modemi yeniden başlatın
```

### Detaylı Sorun Giderme
Detaylı sorun giderme için [SORUN-GIDERME.md](SORUN-GIDERME.md) dosyasını inceleyin.

---

## 🤝 Katkıda Bulunma

GEKAI DNS Optimizer'a katkıda bulunmak ister misiniz? Harika! İşte nasıl yapabileceğiniz:

### Nasıl Katkıda Bulunabilirim?

1. **Hata Bildirin** - [Issues](https://github.com/MiyamotoGEKAI/GEKAIDNS.git/issues) sayfasında hata bildirin
2. **Özellik Önerin** - Yeni özellik önerileri için issue açın
3. **Kod Katkısı** - Pull Request gönderin
4. **Belgeleme** - Dokümantasyonu geliştirin
5. **Test Etme** - Farklı Windows sürümlerinde test edin

### Geliştirme Ortamı
```bash
# Repoyu klonlayın
git clone https://github.com/MiyamotoGEKAI/GEKAIDNS.git

# Dizine gidin
cd GEKAI-DNS-Optimizer

# Değişiklik yapın
# Test edin
# Pull Request gönderin
```

### Kod Standartları
- **Batch Script:** Temiz, yorum satırlı, anlaşılır kod
- **PowerShell:** PowerShell best practices takip edilmeli
- **Dosya Adları:** Anlaşılır ve tutarlı olmalı
- **Yorumlar:** Türkçe ve İngilizce yorumlar kabul edilir

---

## 📄 Lisans

Bu proje **MIT License** ile lisanslanmıştır. Detaylar için [LICENSE](LICENSE) dosyasını inceleyin.

### Lisans Özeti
- ✅ **Ticari kullanım** serbesttir
- ✅ **Değiştirme** serbesttir
- ✅ **Dağıtma** serbesttir
- ✅ **Özel kullanım** serbesttir
- ❌ **Sorumluluk Reddi** vardır
- ❌ **Garanti** verilmez

---

## 📞 İletişim

### 🏢 GEKAI Hakkında
GEKAI, yapay zeka ve yazılım çözümleri konusunda uzmanlaşmış bir teknoloji şirketidir. İnovatif ve kullanıcı dostu yazılımlar geliştirmeye odaklanmaktadır.

### İletişim Bilgileri
- **Web Sitesi:** [www.gekai.com](https://www.alperenyalcin.com)
- **E-posta:** [dev@gekai.com](mailto:dev@gekai.com)
- **GitHub:** [@GEKAI](https://github.com/MiyamotoGEKAI)
- **Twitter:** 

### Destek
- **Hata Bildirimi:** [GitHub Issues](https://github.com/MiyamotoGEKAI/GEKAIDNS.git/issues)
- **Özellik İstekleri:** [GitHub Issues](https://github.com/MiyamotoGEKAI/GEKAIDNS.git/issues)
- **Sorular:** [GitHub Discussions](https://github.com/MiyamotoGEKAI/GEKAIDNS.git/discussions)

---

## 🙏 Teşekkürler

- **GoodbyeDPI** - İlk ilham kaynağımız
- **Cloudflare** - Hızlı ve güvenilir DNS hizmeti
- **Google** - Güvenilir DNS altyapısı
- **Open Source Community** - Destek ve katkılar için

---

## 📊 İstatistikler

<div align="center">
  <img src="https://img.shields.io/github/stars/GEKAI/GEKAI-DNS-Optimizer?style=social" alt="Stars">
  <img src="https://img.shields.io/github/forks/GEKAI/GEKAI-DNS-Optimizer?style=social" alt="Forks">
  <img src="https://img.shields.io/github/watchers/GEKAI/GEKAI-DNS-Optimizer?style=social" alt="Watchers">
</div>

<div align="center">
  <img src="https://img.shields.io/github/languages/code-size/GEKAI/GEKAI-DNS-Optimizer" alt="Code Size">
  <img src="https://img.shields.io/github/repo-size/GEKAI/GEKAI-DNS-Optimizer" alt="Repo Size">
  <img src="https://img.shields.io/github/last-commit/GEKAI/GEKAI-DNS-Optimizer" alt="Last Commit">
</div>

---

<div align="center">
  <h3>⭐ Eğer bu proje işinize yaradıysa lütfen yıldız vermeyi unutmayın! ⭐</h3>
  <p>GEKAI DNS Optimizer - İnternet özgürlüğü için tek tıkla çözüm! 🚀</p>
</div>