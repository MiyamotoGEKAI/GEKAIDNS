# GEKAI DNS Optimizer

[![Version](https://img.shields.io/badge/Version-2.0-blue?style=for-the-badge&logo=windows&logoColor=white)](https://github.com/GEKAI/GEKAI-DNS-Optimizer/releases)
[![License](https://img.shields.io/badge/License-MIT-green?style=for-the-badge)](LICENSE)
[![Windows](https://img.shields.io/badge/Windows-0078D4?style=for-the-badge&logo=windows&logoColor=white)](https://github.com/GEKAI/GEKAI-DNS-Optimizer)
[![Status](https://img.shields.io/badge/Status-Active-brightgreen?style=for-the-badge)](https://github.com/GEKAI/GEKAI-DNS-Optimizer)

---

## 🚀 Hızlı Başlangıç

### En Basit Kullanım
```bash
# 1. İndir

# 2. Yönetici olarak çalıştır
# Sağ tık > Yönetici olarak çalıştır

# 3. Engelli sitelere erişim keyfini çıkar!
```

### Tüm Dosyalar
| Dosya | Açıklama |
|-------|----------|
| [🌟 GEKAI-EN-BASIT.bat](GEKAI-EN-BASIT.bat) | En basit versiyon (önerilen) |
| [⚡ GEKAI-One-Click.bat](GEKAI-One-Click.bat) | Tek tıkla çözüm |
| [💻 GEKAI-PowerShell-Simple.ps1](GEKAI-PowerShell-Simple.ps1) | PowerShell versiyonu |
| [🇹🇷 GEKAI-DNS-Turkce.bat](GEKAI-DNS-Turkce.bat) | Türkçe arayüz |

---

## ✨ Özellikler

- ✅ **Tek tıkla çalışma** - Sadece çalıştır, otomatik her şeyi yapsın
- ✅ **Otomatik DNS bulma** - En hızlı DNS sunucusunu bulur
- ✅ **Engelli sitelere erişim** - Discord, YouTube, Twitter, Instagram
- ✅ **Otomatik geri yükleme** - Program kapatılınca eski ayarlara döner
- ✅ **Çoklu DNS desteği** - Cloudflare, Google, Quad9, OpenDNS
- ✅ **Tüm Windows sürümleri** - Windows 7/8/10/11 desteği
- ✅ **Güvenli** - Kalıcı değil, PC yeniden başlatınca düzelir

---

## 🎯 Nasıl Çalışır?

1. **DNS Testi** - En hızlı DNS sunucusunu test eder
2. **Ayarları Uygular** - Bulunan DNS ayarlarını uygular
3. **Cache Temizler** - DNS önbelleğini temizler
4. **Erişim Açar** - Engelli sitelere erişimi sağlar
5. **Geri Yükler** - Program kapatılınca eski ayarlara döner

---

## 📋 Sistem Gereksinimleri

- **İşletim Sistemi:** Windows 7/8/10/11
- **RAM:** 512 MB
- **Depolama:** 1 MB
- **İnternet:** Aktif bağlantı
- **Haklar:** Yönetici hakları

---

## 🔧 Kullanım

### Adım 1: İndir
```bash
# GitHub'dan indir
git clone https://github.com/MiyamotoGEKAI/GEKAIDNS.git

# Veya doğrudan indir
curl -o GEKAI-EN-BASIT.bat 
```

### Adım 2: Çalıştır
```bash
# Yönetici olarak çalıştır
Sağ tık > Yönetici olarak çalıştır > Evet
```

### Adım 3: Kullan
- Discord'a giriş yap
- YouTube izle
- Twitter kullan
- Diğer engelli sitelere eriş

---

## 🛠️ Manuel DNS Değiştirme

Eğer programlar çalışmazsa:

### Windows 10/11
1. **Ayarlar > Ağ ve İnternet**
2. **Wi-Fi/Ethernet > Özellikler**
3. **IP ayarlarını düzenle**
4. **DNS sunucusunu manuel olarak ayarla**
5. **Tercih edilen DNS:** `1.1.1.1`
6. **Yedek DNS:** `8.8.4.4`

### Komut Satırı
```cmd
# Cloudflare DNS
netsh interface ipv4 set dns name="Ethernet" static 1.1.1.1 primary
netsh interface ipv4 add dns name="Ethernet" 8.8.4.4 index=2
ipconfig /flushdns

# Geri yükleme
netsh interface ipv4 set dns name="Ethernet" dhcp
```

---

## 🔍 Sorun Giderme

### Yaygın Sorunlar

#### Sorun: Program açılmıyor
```bash
Çözüm 1: Sağ tıklayıp "Yönetici olarak çalıştır"
Çözüm 2: Antivirüsü geçici olarak devre dışı bırak
Çözüm 3: Farklı bir .bat dosyasını dene
```

#### Sorun: DNS değişmiyor
```bash
Çözüm 1: Manuel DNS değiştirmeyi dene
Çözüm 2: PowerShell versiyonunu kullan
Çözüm 3: Ağ bağlantını kontrol et
```

#### Sorun: İnternet kesiliyor
```bash
Çözüm 1: Programı kapat (otomatik düzelir)
Çözüm 2: CMD'ye yaz: ipconfig /flushdns
Çözüm 3: Modemi yeniden başlat
```

### Detaylı çözümler için: [SORUN-GIDERME.md](SORUN-GIDERME.md)

---

## 🌐 Desteklenen DNS Sunucuları

| DNS Sunucusu | IP Adresi | Özellik |
|-------------|----------|---------|
| Cloudflare | 1.1.1.1 | En hızlı, gizlilik odaklı |
| Google | 8.8.8.8 | Güvenilir, stabil |
| Quad9 | 9.9.9.9 | Güvenlik odaklı |
| OpenDNS | 208.67.222.222 | Aile filtresi |
| AdGuard | 94.140.14.14 | Reklam engelleme |

---

## 📊 Ekran Görüntüleri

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
```

---

## 🤝 Katkıda Bulunma

Katkılarınızı bekliyoruz! Nasıl katkıda bulunabileceğinizi öğrenin: [CONTRIBUTING.md](CONTRIBUTING.md)

### Nasıl Başlarım?
1. **Forklayın:** `git clone https://github.com/MiyamotoGEKAI/GEKAIDNS.git`
2. **Dal oluşturun:** `git checkout -b feature/your-feature`
3. **Değişiklik yapın:** Kodunuzu geliştirin
4. **Pushlayın:** `git push origin feature/your-feature`
5. **Pull Request açın:** Değişikliklerinizi gönderin

---

## 📄 Lisans

Bu proje **MIT License** ile lisanslanmıştır. Detaylar için: [LICENSE](LICENSE)

### Lisans Özeti
- ✅ Ticari kullanım serbest
- ✅ Değiştirme serbest
- ✅ Dağıtma serbest
- ✅ Özel kullanım serbest

---

## 📞 İletişim

### 🏢 GEKAI Hakkında
GEKAI, yapay zeka ve yazılım çözümleri konusunda uzmanlaşmış bir teknoloji şirketidir.

### İletişim Bilgileri
- **Web:** [www.gekai.com](https://www.alperenyalcin.com)
- **E-posta:** [dev@gekai.com](mailto:dev@gekai.com)
- **GitHub:** [@GEKAI](https://github.com/MiyamotoGEKA)
- **Hata Bildir:** [GitHub Issues](https://github.com/MiyamotoGEKA)

---

## 🙏 Teşekkürler

- **GoodbyeDPI** - İlk ilham kaynağımız
- **Cloudflare** - Hızlı DNS hizmeti
- **Google** - Güvenilir DNS altyapısı
- **Açık Kaynak Topluluğu** - Destek için

---

## 📈 İstatistikler

[![Stars](https://img.shields.io/github/stars/GEKAI/GEKAI-DNS-Optimizer?style=social)](https://github.com/GEKAI/GEKAI-DNS-Optimizer)
[![Forks](https://img.shields.io/github/forks/GEKAI/GEKAI-DNS-Optimizer?style=social)](https://github.com/GEKAI/GEKAI-DNS-Optimizer)
[![Issues](https://img.shields.io/github/issues/GEKAI/GEKAI-DNS-Optimizer)](https://github.com/GEKAI/GEKAI-DNS-Optimizer/issues)

---

<div align="center">
  <h3>⭐ Eğer bu proje işinize yaradıysa lütfen yıldız vermeyi unutmayın! ⭐</h3>
  <p>GEKAI DNS Optimizer - İnternet özgürlüğü için tek tıkla çözüm! 🚀</p>
</div>