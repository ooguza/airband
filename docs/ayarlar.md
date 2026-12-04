# Airband ayarları

Airband Local, AirPods mikrofonu kullanılırken çıkış sesinin düşük kaliteli telefon moduna düşmesini önlemek için Apple'ın 48 kHz Stereo HFP modunu etkinleştirmeye çalışır. Anında Mikrofon açıksa mikrofon bağlantısını hazır tutar; ses kaydetmez veya saklamaz. Menüde 48 kHz yazması tek başına yeterli değildir: normal müzik modu A2DP de 48 kHz olabilir. Yüksek kaliteli çift yönlü mod için Stereo HFP durumuna bakılır.

Bu depodaki uyarlama macOS 15 hedefini ve Türkçe desteğini içerir. Yerel uygulama kimliği ana projeden ayrıdır.

| Menü | Anlamı |
|---|---|
| Ana anahtar | Ses modunu etkinleştirir. Kapatıldığında normal A2DP müzik moduna dönmeyi dener. Bir başka uygulama mikrofonu kullanıyorsa geçiş gecikebilir. |
| Anında Mikrofon (<100 ms) | Mikrofon bağlantısını hazır tutar. Mikrofon izni gerektirir. 100 ms altı ifadesi projenin hedefidir; bu bilgisayarda gecikmeyi ölçmedik. |
| Boştayken Duraklat | Mac'te kullanıcı etkinliği olmadığında 5, 10 veya 30 dakika sonra özel modu bırakır. Varsayılan 10 dakika; Hiçbir Zaman seçilirse bu zamanlayıcı kapanır. Kullanıcı etkinliği dönünce yeniden etkinleşir. |
| Ses Çalarken Etkin Tut | Ses çıkışı etkin olduğu sürece boşta kalma nedeniyle duraklatmayı erteler. Varsayılan açık. Uyku ve ekran kilidi seçeneklerinden ayrıdır. |
| Bağlanınca Etkinleştir | Desteklenen kulaklık bağlanınca ana anahtarı otomatik açar. Uygulamanın çalışıyor olması gerekir. Varsayılan kapalı. |
| Uykuda Duraklat | Mac uykuya girince özel ses modunu bırakır, uyanınca koşulları tekrar değerlendirir. Varsayılan açık. |
| Ekran Kilitlendiğinde Duraklat | Ekranı kilitleyince modu bırakır. Varsayılan kapalı. Açılırsa kilitliyken devam eden görüşmeyi veya sesi etkileyebilir. |
| Örnekleme Hızını Menü Çubuğunda Göster | Simgenin yanına 48k gibi durum bilgisi ekler. Ses kalitesini değiştirmez. |
| Girişte Başlat | Mac hesabına giriş yaptığında Airband'i başlatır. Kulaklık bağlanınca etkinleştirme seçeneğinden farklıdır. |
| Güncellemeler | Bu yerel macOS 15 sürümünde devre dışıdır; resmî sürüm macOS 26 istediği için otomatik üzerine kurulmaz. |
| Tanılama | Profil, örnekleme hızı ve bağlantı bayraklarını gösterir. Olay Günlüğü yalnızca uygulama olaylarıdır, ses kaydı değildir. Günlük bellekte tutulur. |
| Airband’den Çık | Uygulamayı kapatır ve tuttuğu ses/mikrofon bağlantısını bırakır. |

## Durum mesajları

- **48 kHz Yüksek Kaliteli Stereo:** Hedeflenen çift yönlü ses modu etkin.
- **Mikrofon Hazır:** Airband mikrofon bağlantısını hazır tutuyor. Bu, başka bir uygulamanın ses kaydettiğini göstermez.
- **Mikrofon Etkin:** CoreAudio giriş aygıtının kullanıldığını bildiriyor.
- **48 kHz için sesi duraklatın:** Geçiş için ses çıkışının kısa süre boşta kalması gerekiyor. Bazı uygulamalar sesi duraklatsanız da çıkış bağlantısını açık tutabilir.
- **Bluetooth aygıtı engelliyor:** macOS izin bayrağı kapalı; bağlı Bluetooth klavye/fare/kontrolcü buna yol açabiliyor. USB veya kablolu kullanım ayrı değerlendirilir.
- **Duraklatıldı:** Boşta kalma, uyku veya ekran kilidi ayarlarından biri devrede.

Stereo HFP, normal A2DP müzik moduyla aynı ses karakterine sahip olmayabilir; Spatial Audio ve kulaklığın sap kontrolleri değişebilir. Pil etkisi ölçülmedi.

## Dil

Türkçe ve İngilizce, macOS'un yerel dil kaynaklarıyla desteklenir. Uygulama dili macOS Sistem Ayarları > Genel > Dil ve Bölge > Uygulamalar bölümünden değiştirilebilir; dil değişikliğinden sonra uygulamayı yeniden açın.
