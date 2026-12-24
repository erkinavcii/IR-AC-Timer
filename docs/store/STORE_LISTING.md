# Mağaza metinleri (Google Play)

Yalnızca Android: iPhone'da kızılötesi verici yok. Play'de ayrı bir anahtar kelime alanı olmadığı için hedef kelimeler başlık, kısa açıklama ve uzun açıklamanın içinde geçiyor.

- Kategori: Araçlar
- Gizlilik politikası: `https://erkinavcii.github.io/project-configs/IRACTimer/privacy.html` (sayfa `project-configs` `main` dalına girince açılır)
- Görseller: `docs/store/tr`, `docs/store/en`. Yeniden üretmek için: `flutter test tool/store_screenshots/store_screenshots_test.dart`

## Türkçe (tr-TR)

- **Başlık (27/30):** AC Timer: Klima Zamanlayıcı
- **Kısa açıklama (73/80):** Telefonun kızılötesi vericisiyle klimayı istediğin saatte otomatik kapat.
- **Hedef kelimeler:** klima zamanlayıcı, klima kapatma, klima kumandası, kızılötesi kumanda, IR kumanda, uyku zamanlayıcı, klima saati, otomatik kapatma

**Uzun açıklama (1560/4000)**

```text
Klima bütün gece açık kalmasın. AC Timer, telefonunun kızılötesi (IR) vericisiyle klimana kapatma sinyalini senin seçtiğin anda gönderir.

ÖNEMLİ: Telefonunda kızılötesi verici olmalı (birçok Xiaomi, Redmi, POCO ve bazı Huawei modellerinde var). Sinyal gönderilirken telefon klimayı görecek bir yerde durmalı.

NASIL ÇALIŞIR
1. Telefonu klimaya dönük bırak.
2. Süreyi ya da saati seç.
3. Başlat'a dokun ve uyu.

ÜÇ ZAMANLAMA
• Geri sayım: 15 dakikadan 4 saate hazır süreler ya da kendi süren
• Zamanlı: her gün aynı saatte
• Döngü: seçtiğin aralıkla tekrar, isteğe bağlı başlangıç ve bitiş saati

KLİMANI SİHİRBAZLA BUL
• 14 kod setini tek tek dene, klimanın tepki verdiğini kaydet
• Kendi kumandanın ham IR kodunu ve frekansını elle ekle
• Aynı kodla hem açılan hem kapanan klimalar için uyarı

GÜVENİLİR GÖNDERİM
• Zamanlanan sinyal 3 kez gönderilir
• Telefon uyku modundayken de çalışacak şekilde kurulur
• Telefon yeniden başlarsa görev geri yüklenir

ELİNİN ALTINDA
• Ana ekran widget'ı ve Hızlı Ayarlar kutucuğuyla tek dokunuşta kapat
• Kullanım istatistikleri
• Profilleri yedekle ve başka telefona taşı
• Koyu tema, Türkçe ve İngilizce

GİZLİLİK
Hesap yok, reklam yok, internet izni yok. Profillerin ve ayarların telefonunda durur.

UYUMLULUK
Kod setleri LG, Beko, Arçelik, Samsung, Daikin, Vestel, Mitsubishi Electric, Midea, Toshiba, Panasonic ve başka markaların bazı modelleri için hazırlandı; her model desteklenmeyebilir. Gece güvenmeden önce Sinyali Test Et ile dene. Marka adları sahiplerine aittir; uygulamanın bu markalarla bağlantısı yoktur.
```

## English (en-US)

- **Başlık (24/30):** AC Timer: IR Sleep Timer
- **Kısa açıklama (67/80):** Turn your air conditioner off on time with your phone's IR blaster.
- **Hedef kelimeler:** ac timer, air conditioner timer, ac remote, ir remote, ir blaster, sleep timer, turn off ac, infrared remote

**Uzun açıklama (1599/4000)**

```text
Stop leaving the air conditioner on all night. AC Timer uses your phone's infrared (IR) blaster to send the off signal at the moment you choose.

IMPORTANT: Your phone needs an IR blaster (many Xiaomi, Redmi, POCO and some Huawei models have one). The phone must have a clear view of the AC when the signal is sent.

HOW IT WORKS
1. Leave the phone facing the AC.
2. Pick a duration or a time.
3. Tap Start and go to sleep.

THREE WAYS TO SCHEDULE
• Countdown: presets from 15 minutes to 4 hours, or your own time
• Scheduled: the same time every day
• Cycle: repeats at the interval you choose, with optional start and end times

FIND YOUR AC WITH THE WIZARD
• Try 14 code sets one by one and save the one your AC responds to
• Add the raw IR code and carrier frequency of your own remote
• A warning for units that use one code for both on and off

BUILT TO FIRE ON TIME
• Scheduled signals are sent 3 times
• Set up to run while the phone is in sleep mode
• Your timer is restored after a restart

ALWAYS AT HAND
• One-tap off from the home screen widget or the Quick Settings tile
• Usage statistics
• Back up your profiles and move them to another phone
• Dark theme, English and Turkish

PRIVACY
No account, no ads, no internet permission. Your profiles and settings stay on your phone.

COMPATIBILITY
The code sets cover some models from LG, Beko, Arçelik, Samsung, Daikin, Vestel, Mitsubishi Electric, Midea, Toshiba, Panasonic and others; not every model is supported. Use Test Signal before you rely on it overnight. Brand names belong to their owners; the app is not affiliated with them.
```
