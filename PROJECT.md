# GEKAI DNS Optimizer - Proje Yapılandırması

## Proje Bilgileri

- **Proje Adı:** GEKAI DNS Optimizer
- **Versiyon:** 2.0.0
- **Geliştirici:** GEKAI
- **Lisans:** MIT
- **Dil:** Batch Script, PowerShell
- **Platform:** Windows

## Dosya Yapısı

```
GEKAI-DNS-Optimizer/
├── README.md                    # Ana dokümantasyon
├── LICENSE                      # MIT Lisansı
├── CHANGELOG.md                 # Değişiklik günlüğü
├── CONTRIBUTING.md              # Katkı rehberi
├── CODE_OF_CONDUCT.md           # Davranış kuralları
├── SECURITY.md                  # Güvenlik politikası
├── TROUBLESHOOTING.md           # Sorun giderme rehberi
├── SORUN-GIDERME.md             # Türkçe sorun giderme
├── .gitignore                   # Git ignore dosyası
├── .github/
│   ├── ISSUE_TEMPLATE/
│   │   ├── bug_report.yml       # Hata bildirim şablonu
│   │   ├── feature_request.yml  # Özellik istek şablonu
│   │   └── question.yml          # Soru sorma şablonu
│   └── workflows/               # GitHub Actions (gelecek)
├── src/                         # Kaynak kodları
│   ├── web/                     # Web versiyonu (Next.js)
│   │   ├── app/
│   │   ├── components/
│   │   ├── lib/
│   │   └── ...
│   └── scripts/                 # Script dosyaları
│       ├── GEKAI-EN-BASIT.bat           # En basit versiyon
│       ├── GEKAI-One-Click.bat          # Tek tıkla versiyon
│       ├── GEKAI-Ultra-Simple.bat       # Ultra basit versiyon
│       ├── GEKAI-DNS-Turkce.bat         # Türkçe versiyon
│       ├── GEKAI-PowerShell-Simple.ps1  # PowerShell versiyonu
│       └── GEKAI-DNS-Optimizer-Pro.bat  # Pro versiyon
└── docs/                        # Dokümantasyon (gelecek)
    ├── user-guide/
    ├── developer-guide/
    └── api-reference/
```

## Versiyonlama

### Mevcut Versiyon: 2.0.0
- **Yayın Tarihi:** 2024-01-15
- **Durum:** Stable
- **Destek:** Aktif

### Versiyon Politikası
- **Major:** Büyük değişiklikler, uyumsuzluklar
- **Minor:** Yeni özellikler, geriye uyumlu
- **Patch:** Hata düzeltmeleri, küçük iyileştirmeler

## Geliştirme Ortamı

### Gerekli Araçlar
- **Windows:** 7/8/10/11
- **PowerShell:** 5.0 veya üzeri
- **Git:** Sürüm kontrolü için
- **Metin Editörü:** VS Code, Notepad++, vb.

### Kurulum
```bash
# Repoyu klonla
git clone https://github.com/GEKAI/GEKAI-DNS-Optimizer.git

# Dizine git
cd GEKAI-DNS-Optimizer

# Değişiklikleri yap
# Test et
# Push yap
```

## Test Senaryoları

### Temel Testler
1. **Yönetici hakları ile çalıştırma**
2. **Farklı Windows sürümlerinde test**
3. **Farklı ağ bağlantıları ile test**
4. **DNS değiştirme testi**
5. **Geri yükleme testi**

### Hata Senaryoları
1. **Yönetici hakları olmadan çalıştırma**
2. **İnternet bağlantısı olmadan çalıştırma**
3. **DNS sunucularına ulaşılamaması**
4. **Antivirüs engellemesi**
5. **Windows güvenlik duvarı engellemesi**

## Kod Standartları

### Batch Script (.bat)
- **Yorum satırları:** `::` veya `REM`
- **Değişken adları:** Anlaşılır, büyük harf
- **Hata kontrolü:** `if %errorLevel% neq 0`
- **Kullanıcı mesajları:** Türkçe, anlaşılır

### PowerShell (.ps1)
- **Best practices:** PowerShell standartları
- **Error handling:** `try-catch` blokları
- **Functions:** Fonksiyon tabanlı yapı
- **Comments:** Detaylı açıklamalar

## Güvenlik

### Güvenlik İlkeleri
- **Kalıcı değil:** PC yeniden başlatınca düzelir
- **Veri gökmez:** Kişisel veri toplamaz
- **Açık kaynak:** Kodlar şeffaf
- **Güvenli DNS:** Sadece güvenilir sunucular

### Güvenlik Testleri
- **Statik kod analizi**
- **Bağımlılık taraması**
- **Penetration testing**
- **Kullanıcı testleri"

## Dağıtım

### Resmi Kanallar
- **GitHub:** https://github.com/GEKAI/GEKAI-DNS-Optimizer
- **Web Sitesi:** https://www.gekai.com (gelecek)
- **Package Manager:** (gelecek planı)

### İndirme İstatistikleri
- GitHub releases üzerinden takip
- Download sayısı
- Star sayısı
- Fork sayısı

## Topluluk

### Katkıda Bulunanlar
- **Geliştiriciler:** Kod katkısı
- **Testçiler:** Hata raporlama
- **Çevirmenler:** Dil desteği
- **Kullanıcılar:** Geri bildirim

### İletişim
- **GitHub Issues:** Hata ve özellik bildirimi
- **GitHub Discussions:** Genel tartışmalar
- **E-posta:** [dev@gekai.com](mailto:dev@gekai.com)
- **Twitter:** [@GEKAI_AI](https://twitter.com/GEKAI_AI)

## Gelecek Planları

### Kısa Vadeli (2.1.0)
- 🎨 **Grafiksel arayüz** - GUI tabanlı versiyon
- 🌍 **Çoklu dil desteği** - İngilizce, Almanca, Fransızca
- 📱 **Mobil uygulama** - Android ve iOS

### Orta Vadeli (2.2.0)
- 🌐 **VPN entegrasyonu** - Basit VPN özellikleri
- 🔒 **Güvenlik modu** - Ek güvenlik özellikleri
- 📊 **Ağ izleme** - Gerçek zamanlı performans

### Uzun Vadeli (3.0.0)
- 🔄 **Otomatik güncelleme** - Otomatik güncelleme sistemi
- ☁️ **Bulut tabanlı** - Bulut senkronizasyonu
- 🤖 **AI optimizasyonu** - Yapay zeka destekli DNS seçimi

## Lisans ve Yasal

### Lisans
- **Lisans Türü:** MIT License
- **Ticari kullanım:** Serbest
- **Değiştirme:** Serbest
- **Dağıtım:** Serbest

### Yasal Uyarılar
- **Sorumluluk Reddi:** Yazılım "olduğu gibi" sağlanır
- **Garanti:** Hiçbir garanti verilmez
- **Kullanım sorumluluğu:** Kullanıcının kendi sorumluluğundadır

## Destek

### Resmi Destek
- **Dokümantasyon:** README.md ve diğer .md dosyaları
- **Sorun giderme:** TROUBLESHOOTING.md
- **GitHub Issues:** Hata bildirimi
- **E-posta:** [dev@gekai.com](mailto:dev@gekai.com)

### Topluluk Desteği
- **GitHub Discussions:** Genel sorular ve tartışmalar
- **Stack Overflow:** (gelecek planı)
- **Discord Server:** (gelecek planı)
- **Reddit Community:** (gelecek planı)

---

**Son güncelleme:** 2024-01-15  
**Proje sahibi:** GEKAI  
**İletişim:** [dev@gekai.com](mailto:dev@gekai.com)