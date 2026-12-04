# Airband

AirPods mikrofonu kullanılırken 48 kHz Stereo HFP modunu etkinleştirmeye çalışan bir macOS menü çubuğu uygulaması. Bu depo, **macOS 15 uyumluluğu ve yerel Türkçe desteği** eklenmiş bağımsız bir uyarlamadır.

## Ana proje ve kaynak

Airband, **Kaeden Murphy** tarafından geliştirilmiştir. Ses motoru, uygulama mimarisi ve görsel kaynaklar ana projeden gelir.

- **Ana proje:** [tangled.org/kaeden.codes/airband](https://tangled.org/kaeden.codes/airband)
- **Ana projenin GitHub aynası:** [kaedendev/airband](https://github.com/kaedendev/airband)
- **Temel alınan kaynak commit:** [`a4832a2e2e126e62a24b13172f2db207d5eb4c43`](https://github.com/kaedendev/airband/commit/a4832a2e2e126e62a24b13172f2db207d5eb4c43)
- **Lisans:** [MIT](LICENSE); özgün telif bildirimi korunmuştur.

Bu depo, kaynak kodun belirtilen commit'ten alınan ve aşağıdaki değişikliklerle uyarlanan bir kopyasıdır. Ana projenin resmî dağıtımı değildir; önceki Git geçmişi bu depoya aktarılmamıştır.

## Bu sürümde yapılanlar

- Minimum macOS hedefi 26'dan **15.0**'a indirildi. Apple Silicon için derleme ve paketleme uyarlandı.
- macOS 15 ile uyumlu `.icns` simgesi paketlemeye eklendi.
- **Türkçe ve İngilizce yerel dil kaynakları** eklendi: menüler, durum mesajları, erişilebilirlik etiketleri ve mikrofon izin açıklaması. 82 arayüz anahtarı iki dilde eşleştirildi.
- Uzun Türkçe metinler için özel menü satırları genişletildi.
- Dil kaynağı yükleme, çeviri anahtarları ve biçim belirteçleri için testler eklendi.
- Ayrı uygulama kimliği (`codes.kaeden.airband.local15`) kullanıldı. Mevcut yerel kurulum adı `Airband Local` olarak korunur.
- Uyumlu sürümün ana projenin macOS 26 dağıtımıyla değiştirilmesini önlemek için **uzak güncellemeler kapatıldı**; besleme, anahtar ve güncelleme servisi tanımları kaldırıldı. Sparkle bağımlılığı ve ilgili kaynak kod henüz kaldırılmadı.
- App Sandbox ve mikrofon yetkisi korundu. Ana uygulamaya ağ veya Bluetooth yetkisi eklenmedi.
- Paketleme varsayılan olarak yerel ad-hoc imza kullanır. Ana geliştiricinin imza kimliğine veya yayınlama altyapısına bağlı değildir.

Ayrıntılar: [Değişiklikler](CHANGELOG.md) · [Ayarların açıklaması](docs/ayarlar.md)

## Gereksinimler ve kapsam

- **Çalıştırma:** macOS 15.0 veya üzeri, Apple Silicon, Stereo HFP destekleyen kulaklık ve sistem.
- **Doğrulanan ortam:** macOS 15.7.5, M3 Max, AirPods Pro 3.
- **Derleme:** Swift 6.2 araç zinciri ve macOS 26 veya daha yeni SDK. Yerel doğrulama Xcode 26.3, Swift 6.2.4 ve SDK 26.2 ile yapıldı.
- Intel, diğer kulaklıklar ve diğer macOS sürümleri bu uyarlama için doğrulanmadı. iPhone uygulaması değildir.

Uygulama Apple'ın belgelenmemiş CoreAudio/Bluetooth özelliklerine dayanır. İşletim sistemi veya kulaklık yazılımı değişiklikleri davranışı değiştirebilir.

## Kaynaktan derleme

```sh
git clone https://github.com/ooguza/airband.git
cd airband
swift test
./scripts/build-app.sh
```

Çıktı: `dist/Airband.app`. Script Apple Silicon için derler ve varsayılan olarak ad-hoc imzalar. Bu çıktı noter onaylı bir dağıtım değildir. Kendi geçerli imza kimliğiniz varsa `SIGN_IDENTITY` ile belirtebilirsiniz; noter onayı ayrıca yapılmalıdır.

Yerelde ana proje ile yan yana kurmak için:

```sh
ditto dist/Airband.app "/Applications/Airband Local.app"
open "/Applications/Airband Local.app"
```

Uygulama menü çubuğunda görünür. **Anında Mikrofon** kullanıldığında mikrofon izni gerekir. Dili **Sistem Ayarları → Genel → Dil ve Bölge → Uygulamalar** bölümünden değiştirebilirsiniz; uygulamayı yeniden açın. Sistem dilini değiştirmek gerekmez.

## Kullanım ve sınırlamalar

1. Desteklenen AirPods'u Mac'e bağlayın ve menü çubuğundaki ana anahtarı açın.
2. Geçiş bekliyorsa çalan sesi kısa süre duraklatın. Bazı uygulamalar duraklatıldığında da ses çıkışını açık tutabilir.
3. Bluetooth klavye, fare veya kontrolcü macOS'un Stereo HFP iznini engelleyebilir. Tanılama bölümündeki durumu kontrol edin.
4. **Anında Mikrofon**, mikrofon bağlantısını hazır tutarak bir uygulama mikrofon istediğinde bağlantı kurma beklemesini azaltmayı amaçlar. Airband ses kaydetmez veya saklamaz. Arayüzdeki `<100 ms` hedefi bu uyarlamada ölçülmedi.

**48 kHz yazması tek başına Stereo HFP'nin etkin olduğunu kanıtlamaz.** A2DP müzik modu da 48 kHz olabilir. Tanılamada profil ve giriş etkinliği birlikte değerlendirilmelidir.

Yerel donanım kontrolünde Bluetooth klavye/fare bağlantıları kesildikten sonra `tsco` profili, 48.000 Hz çıkış, `stereo_allowed=true` ve `input_running=true` birlikte görüldü. Pil tüketimi, uçtan uca gecikme ve öznel ses kalitesi ölçülmedi. Spatial Audio ve kulaklık kontrollerinin davranışı farklılaşabilir.

## Doğrulama

- 53 otomatik test geçti.
- Release uygulama paketi oluşturuldu ve katı kod imzası doğrulaması geçti.
- Binary minimum macOS sürümü 15.0, SDK damgası 26.2 olarak kontrol edildi.
- Türkçe/İngilizce kaynak yüklemesi ve Türkçe menü görünümü doğrulandı.

Bu sonuçlar yerel test ortamına aittir; tüm desteklenen donanımlar için garanti değildir.
