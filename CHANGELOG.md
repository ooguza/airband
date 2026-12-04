# Değişiklikler

## 1.1.0 / build 2 — macOS 15 ve Türkçe uyarlaması

### Uyumluluk

- SwiftPM ve uygulama paketindeki minimum sistem hedefi macOS 15.0 oldu.
- Apple Silicon release derlemesinde gerçek SDK ve minimum sistem sürümü linker'a veriliyor.
- Yeni simge derleme hattı yerine macOS 15'te kullanılabilen `AppIcon.icns` paketleniyor.
- Uygulama ayrı kimlikle kuruluyor; ana proje kurulumundan bağımsız ayarlar kullanıyor.

### Dil desteği

- Foundation yerelleştirmesi ve SwiftPM kaynak paketleme desteği eklendi.
- Türkçe ve İngilizce için 82 arayüz anahtarı ve yerel mikrofon izin metinleri eklendi.
- Durum etiketleri, bekleme nedenleri, seçenekler ve erişilebilirlik metinleri yerelleştirildi.
- Özel menü satırları 280'den 340 puntoya genişletildi.
- Dil seçimi macOS'un uygulamaya özel dil tercihini kullanıyor.

### Güncellemeler ve paketleme

- Bu uyarlamada uzak güncelleme beslemesi, açık anahtarı ve servis tanımları kaldırıldı; otomatik güncelleme bayrakları kapalı tutuldu.
- Ana uygulamanın Sparkle mach-lookup istisnaları kaldırıldı. Sandbox ve mikrofon yetkisi korunuyor.
- Sparkle 2.10.1 bağımlılığı korunuyor; uzak güncellemeler etkin değil.
- Build ve DMG scriptlerinde varsayılan imza ad-hoc oldu; isteyen kişi kendi kimliğini belirtebilir.
- Ana projeye özgü yayınlama scripti, mirror iş akışı ve özel CI koşucu ayarları bu kaynak dağıtımına dahil edilmedi.

### Testler

- Dil kaynakları, boş olmayan çeviriler, anahtar eşleşmesi ve biçim belirteçleri kontrol ediliyor.
- Güncelleme yapılandırması testi bu uyarlamadaki kapalı uzak güncelleme davranışını doğruluyor.
- Toplam 53 otomatik test geçti. Ses motorunun geçiş sırası ve temel davranışı değiştirilmedi.

Kaynak ve özgün proje bilgisi için [README](README.md#ana-proje-ve-kaynak).
