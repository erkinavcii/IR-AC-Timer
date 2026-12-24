# Handoff — IR AC Timer v1.2.0

Durum: tüm iş `main`'de. CI (format, analyze, 48 Dart testi, debug APK, Kotlin testleri) yeşil.

## Yapılanlar (özet)
- Yayın: LICENSE, `applicationId = com.erkinavci.iractimer`, `key.properties` ile release imzalama, yeni launcher ikonu (adaptive + PNG + `docs/app_icon_512.png`), sürüm `1.1.0+2`, GitHub Actions CI.
- Refaktör: `main.dart` monoliti → `services/`, `controllers/`, `widgets/`, `utils/`; Kotlin'de `AppConstants`, `IrTransmitter`, `ScheduleCalculator`, `TaskManager`, `QuickTransmit`.
- Özellikler: profil bazlı frekans, 3× yedekli sinyal, kullanım istatistikleri, ana ekran widget'ı, Hızlı Ayarlar kutucuğu, profil yedekleme (JSON/pano), bildirimde DURDUR, kalıcı dil, TR/EN native string'ler, erişilebilirlik etiketleri.
- Düzeltmeler: sihirbazın `power_toggle` sinyallerini reddetmesi, IR/bildirim izni kontrolleri, istatistik doğruluğu, dil değişiminin ekrana geç yansıması.

## Eksik / yapılacaklar
1. **Gerçek cihaz testi (en önemlisi)** — IR'li telefonda:
   - 1 dk geri sayım → klima kapanıyor mu (3× sinyal)
   - Sonsuz döngü bildirimi + DURDUR butonu
   - Reboot sonrası görev geri yükleniyor mu
   - Widget ve Hızlı Ayarlar kutucuğu
   - Daikin/Mitsubishi gibi toggle markada sihirbaz uyarısı
   - Yeni ikonun ana ekranda görünümü (Android 13 tema ikonu dahil)
2. **Release anahtarı** — `android/key.properties` + keystore oluşturulmalı (git'e eklenmez). Yoksa release APK debug anahtarıyla imzalanır, Play'e yüklenemez.
3. **applicationId değişti** — eski (`com.example...`) kurulumlar ayrı uygulama sayılır; eskisini kaldırıp yenisini kurun, profilleri önce **Dışa Aktar** ile yedekleyin.
4. ~~Toolchain uyarıları~~ — v1.2.0: AGP 9.0.1, Gradle 9.1.0, Kotlin 2.3.20, Java 17 (Flutter 3.44 şablonuyla aynı).
5. **Sihirbaz kod verisi** — `lib/data/ac_signals.dart`'taki Samsung/Vestel/Midea setlerinin doğrulanmış OFF kodu yok (`offPattern: ''`). Gerçek kumandadan alınan kodlarla doldurulmalı.
6. **Play Store hazırlığı** — metin ve görseller `docs/store/`, gizlilik sayfası `project-configs/IRACTimer/`. Kalan: iletişim e-postası, `REQUEST_IGNORE_BATTERY_OPTIMIZATIONS` için Play beyanı, IR'li telefonda deneme.
7. **Yol haritası** — `FUTURES.md`: stateful sıcaklık/mod zamanlama, bulut IR veritabanı, Wear OS, ESP32 köprüsü.

## Faydalı komutlar
```bash
flutter pub get
dart format --set-exit-if-changed lib test && flutter analyze && flutter test
flutter build apk --debug
cd android && ./gradlew :app:testDebugUnitTest   # ilk flutter build'den sonra
```

## Notlar
- `.claude/settings.json` Claude Code'un commit/PR attribution satırlarını kapatır.
- MethodChannel adı hâlâ `com.example.ir_ac_timer/ir` (bilinçli; Kotlin namespace ile eşleşiyor).
