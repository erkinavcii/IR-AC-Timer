// lib/l10n/app_strings.dart
// ─────────────────────────────────────────────────────────────
// Centralized localization strings for IR AC Timer.
//
// Architecture note:
//   Keeping all translations in one dedicated file is the
//   recommended approach for small/medium apps without the
//   overhead of ARB files or the flutter_localizations package.
//   If the app grows to 5+ languages, migrate to ARB + gen-l10n.
//
// Usage:
//   AppStrings.get('key')   → returns the string in current lang
//   AppStrings.setLang('en')
//   AppStrings.isTr         → bool shortcut
// ─────────────────────────────────────────────────────────────

class AppStrings {
  static String _lang = 'tr';
  static String get lang => _lang;
  static void setLang(String l) => _lang = l;
  static bool get isTr => _lang == 'tr';

  static final Map<String, Map<String, String>> _t = {
    // ── App header ─────────────────────────────────────────
    'appTitle':       {'tr': 'AC TIMER',                              'en': 'AC TIMER'},
    'appSubtitle':    {'tr': 'Ayarla & Unut · Klima Zamanlayıcı',    'en': 'Set & Forget · AC Scheduler'},

    // ── Status bar ─────────────────────────────────────────
    'irEmitter':      {'tr': 'Kızılötesi Verici',                     'en': 'IR Emitter'},
    'available':      {'tr': 'MEVCUT',                                'en': 'AVAILABLE'},
    'unavailable':    {'tr': 'YOK',                                   'en': 'NOT FOUND'},
    'exactAlarm':     {'tr': 'Hassas Zamanlama',                      'en': 'Exact Alarm'},
    'active':         {'tr': 'AKTİF',                                 'en': 'ACTIVE'},
    'grantPerm':      {'tr': 'İZİN VER',                              'en': 'GRANT'},
    'dozeBattery':    {'tr': 'Doze Modu',                             'en': 'Doze Mode'},
    'batteryExempt':  {'tr': 'MUAF',                                  'en': 'EXEMPT'},
    'disablePerm':    {'tr': 'KAPAT',                                 'en': 'DISABLE'},
    'notifications':  {'tr': 'Bildirimler',                           'en': 'Notifications'},
    'notifDeniedDesc':{'tr': 'Bildirim izni yok: sonsuz döngü bildirimi ve DURDUR butonu görünmez.', 'en': 'No notification permission: the cycle notification and its STOP button will not appear.'},
    'needIrEmitter':  {'tr': 'Bu cihazda kızılötesi verici yok; zamanlayıcı sinyal gönderemez.', 'en': 'This device has no IR emitter; the timer cannot send signals.'},

    // ── Modes ──────────────────────────────────────────────
    'countdown':      {'tr': 'Geri Sayım',                            'en': 'Countdown'},
    'scheduled':      {'tr': 'Zamanlı',                               'en': 'Scheduled'},
    'cycle':          {'tr': 'Döngü',                                 'en': 'Cycle'},

    // ── Countdown picker ───────────────────────────────────
    'quickSelect':    {'tr': 'Hızlı Seçim',                           'en': 'Quick Select'},
    'customTime':     {'tr': 'Özel Süre',                             'en': 'Custom Time'},
    'hour':           {'tr': 'saat',                                  'en': 'hour'},
    'minute':         {'tr': 'dakika',                                'en': 'min'},

    // ── Controls ───────────────────────────────────────────
    'startTimer':     {'tr': 'ZAMANLAYICIYI BAŞLAT',                  'en': 'START TIMER'},
    'cancelTimer':    {'tr': 'İPTAL ET',                              'en': 'CANCEL'},

    // ── Active task display ────────────────────────────────
    'countdownActive':{'tr': 'GERİ SAYIM AKTİF',                     'en': 'COUNTDOWN ACTIVE'},
    'recurringActive':{'tr': 'GÜNLÜK ALARM AKTİF',                   'en': 'DAILY ALARM ACTIVE'},
    'cycleActive':    {'tr': 'DÖNGÜ AKTİF',                          'en': 'CYCLE ACTIVE'},
    'remaining':      {'tr': 'kalan süre',                            'en': 'remaining'},
    'everyDay':       {'tr': 'Her gün',                               'en': 'Every day'},
    'nextSignal':     {'tr': 'sonraki sinyal',                        'en': 'next signal'},
    'cycleUntil':     {'tr': 'Saat',                                  'en': 'Until'},

    // ── Scheduled (alarm) picker ───────────────────────────
    'scheduledTime':  {'tr': 'Kapatma Saati (Günlük Tekrarlar)',      'en': 'Shutdown Time (Daily Repeat)'},
    'scheduledDesc':  {'tr': 'Klima her gün belirlenen saatte kapanır.', 'en': 'AC shuts off daily at the set time.'},

    // ── Cycle picker ───────────────────────────────────────
    'cycleInterval':     {'tr': 'Tekrar Aralığı',                     'en': 'Repeat Interval'},
    'cycleIntervalDesc': {'tr': 'Her bu dakikada bir sinyal gönderilir', 'en': 'IR signal sent every this many minutes'},
    'cycleStart':        {'tr': 'Başlangıç Saati (Opsiyonel)',         'en': 'Start Time (Optional)'},
    'cycleStartDesc':    {'tr': 'Girilmezse şu an itibariyle başlar',  'en': 'If not set, starts from now'},
    'cycleStartEnabled': {'tr': 'Belirli bir saatten başlat',          'en': 'Start at a specific time'},
    'cycleEnd':          {'tr': 'Bitiş Saati (Opsiyonel)',             'en': 'End Time (Optional)'},
    'cycleEndDesc':      {'tr': 'Belirlenen saate kadar tekrarlar, sonra durur', 'en': 'Repeats until the set time, then stops'},
    'cycleNoEnd':        {'tr': 'Süresiz (iptal edilene kadar)',        'en': 'Indefinite (until cancelled)'},
    'cycleNoStart':      {'tr': 'Hemen şimdi başlar',                  'en': 'Starts immediately'},
    'cycleEvery':        {'tr': 'Her',                                 'en': 'Every'},
    'cycleMin':          {'tr': 'dakikada bir',                        'en': 'minutes'},
    'cycleQuick':        {'tr': 'Hızlı Seçim',                        'en': 'Quick Select'},

    // ── Device profile management ──────────────────────────
    'irManagement':   {'tr': 'Klima Profilleri',                      'en': 'AC Profiles'},
    'activeProfile':  {'tr': 'Aktif Profil',                          'en': 'Active Profile'},
    'irPatternLabel': {'tr': 'Ham IR Sinyal Kodları (μs)',             'en': 'Raw IR Signal Pattern (μs)'},
    'saveChanges':    {'tr': 'Kaydet',                                'en': 'Save'},
    'testSignal':     {'tr': 'SİNYALİ TEST ET',                       'en': 'TEST SIGNAL'},
    'addProfile':     {'tr': 'Yeni Profil Ekle',                      'en': 'Add New Profile'},
    'editProfile':    {'tr': 'Profili Düzenle',                       'en': 'Edit Profile'},
    'profileName':    {'tr': 'Profil Adı',                            'en': 'Profile Name'},
    'profileNameHint':{'tr': 'Örn: Yatak Odası Vestel',              'en': 'e.g. Bedroom Vestel'},
    'signalPattern':  {'tr': 'Kapatma Sinyal Kodu (Raw)',             'en': 'Off Signal Pattern (Raw)'},
    'frequency':      {'tr': 'Taşıyıcı Frekans (Hz)',                 'en': 'Carrier Frequency (Hz)'},
    'frequencyHint':  {'tr': 'Genelde 38000 (bazı markalar 36000/40000)', 'en': 'Usually 38000 (some brands 36000/40000)'},
    'invalidFrequency': {'tr': 'Frekans 20000–60000 Hz arası olmalı.',  'en': 'Frequency must be 20000–60000 Hz.'},
    'cancel':         {'tr': 'İptal',                                 'en': 'Cancel'},
    'add':            {'tr': 'Ekle',                                  'en': 'Add'},
    'save':           {'tr': 'Kaydet',                                'en': 'Save'},

    // ── Xiaomi warning ─────────────────────────────────────
    'xiaomiWarning':  {'tr': 'Xiaomi / Redmi / Poco Uyarısı',        'en': 'Xiaomi / Redmi / Poco Warning'},
    'xiaomiDesc':     {'tr': 'Agresif güç yöneticisi arka plan görevlerini sonlandırabilir. Otomatik Başlatma listesine eklemeyi unutmayın.', 'en': 'Aggressive power management may kill background tasks. Add this app to Autostart list.'},
    'openAutostart':  {'tr': 'Otomatik Başlatma Ayarları',            'en': 'Open Autostart Settings'},

    // ── Find My AC Wizard ──────────────────────────────────
    'findMyAcTitle':  {'tr': '🪄 Klimamın Sinyalini Bul (Sihirbaz)',  'en': '🪄 Find My AC Signal (Wizard)'},
    'findMyAcSub':    {'tr': 'LG, Beko, Samsung, Daikin, Vestel ve diğer markalar için 14 kumanda setini tek tek deneyin.', 'en': 'Try 14 code sets for LG, Beko, Samsung, Daikin, Vestel and more, one by one.'},
    'startWizardBtn': {'tr': 'SİNYAL SİHİRBAZINI BAŞLAT',               'en': 'START SIGNAL WIZARD'},
    'wizardInstruct': {'tr': 'Telefonunuzu klimaya doğrultun ve "Sinyali Gönder" butonuna basın. Klima tepki verene kadar hayır deyip sıradaki sete geçin.', 'en': 'Point phone at AC and tap "Transmit Signal". If no response, tap No to try next set.'},
    'wizardSetLabel': {'tr': 'Deneme Seti:',                          'en': 'Testing Set:'},
    'wizardSend':     {'tr': '📡 SİNYALİ GÖNDER (TEST ET)',             'en': '📡 TRANSMIT SIGNAL (TEST)'},
    'wizardQuestion': {'tr': 'Klimanız bip sesi verip tepki verdi mi?', 'en': 'Did your AC beep and respond?'},
    'wizardNo':       {'tr': 'Hayır (Sonraki ➔)',                     'en': 'No (Next ➔)'},
    'wizardYes':      {'tr': 'Evet, Çalıştı! (Kaydet)',               'en': 'Yes, It Worked! (Save)'},
    'wizardSaved':    {'tr': 'Harika! Sinyal profilinize kaydedildi:', 'en': 'Awesome! Signal saved to your profiles:'},
    'wizardLoop':     {'tr': '14 set tamamlandı, baştan başlanıyor.',  'en': '14 sets completed, looping from start.'},
    'smartOffTitle':  {'tr': '🛡️ Akıllı Kapatma Eşleştirmesi',           'en': '🛡️ Smart Off-Mapping'},
    'smartOffBody':   {'tr': 'Klimanızın protokol ailesi algılandı.\n\nDoğruladığınız sinyal bir mod/derece sinyali olduğu için, gece zamanlayıcı devreye girdiğinde klimanızın kapanmayıp açık kalmasını önlemek amacıyla bu ailenin %100 doğrulanmış "Güç Kapatma (Power OFF)" kodu ana profilinize tanımlandı.', 'en': 'Your AC protocol family was detected.\n\nSince the signal you verified is a mode/temp signal, our verified Power OFF code for this family has been mapped to your profile to ensure your AC turns off reliably when the timer fires.'},
    'smartOffBtn':    {'tr': 'Anladım, Harika!',                       'en': 'Got it, Great!'},
    'missingOffTitle': {'tr': '⚠️ Kapatma Sinyali Gerekli',               'en': '⚠️ Power OFF Signal Required'},
    'missingOffBody':  {'tr': 'Klimanızın marka ailesi tespit edildi, ancak doğruladığınız bu sinyal bir mod/derece veya doğrulanmamış açma/kapama sinyalidir.\n\nElimizde bu marka için henüz doğrulanmış kesin bir "Kapatma (Power OFF)" kodu bulunmuyor. Gece zamanlayıcının klimanızı güvenle kapatabilmesi için Ham IR Kodu Düzenleme ekranından veya ESP32 Sniffer üzerinden kendi kumandanızın kesin Kapatma kodunu eklemenizi öneririz.', 'en': 'Your AC brand family was detected, but the verified signal is a mode/temp or unverified toggle signal.\n\nWe do not currently have a verified Power OFF code for this brand. To ensure reliable power-off, please add your own OFF code via Raw IR Editor or ESP32 Sniffer.'},
    'missingOffBtn':   {'tr': 'Anladım',                                'en': 'Understood'},
    'toggleTitle':     {'tr': '🔁 Aç/Kapa Sinyali Kaydedildi',           'en': '🔁 Power Toggle Saved'},
    'toggleBody':      {'tr': 'Bu marka için aynı kod hem açar hem kapatır (toggle). Profil kaydedildi.\n\nDikkat: Zamanlayıcı tetiklendiğinde klima zaten kapalıysa bu sinyal klimayı AÇAR. Zamanlayıcıyı yalnızca klima çalışırken kurun.', 'en': 'For this brand the same code turns the AC both on and off (toggle). The profile was saved.\n\nNote: if the AC is already off when the timer fires, this signal will turn it ON. Only set a timer while the AC is running.'},
    'toggleBtn':       {'tr': 'Anladım',                                'en': 'Got it'},
    'wizardOffSuffix': {'tr': 'Zamanlayıcı Kapatma Profili',            'en': 'Timer OFF Profile'},

    // ── Feedback / snackbars ───────────────────────────────
    'timerSetOk':     {'tr': 'Zamanlayıcı başarıyla kuruldu!',        'en': 'Timer scheduled successfully!'},
    'alarmSetOk':     {'tr': 'Günlük alarm kuruldu!',                 'en': 'Daily alarm scheduled!'},
    'cycleSetOk':     {'tr': 'Döngü başarıyla başlatıldı!',          'en': 'Cycle started successfully!'},
    'timerCancelled': {'tr': 'Zamanlama iptal edildi.',               'en': 'Timer cancelled.'},
    'invalidPattern': {'tr': 'IR kodu geçersiz!',                     'en': 'Invalid IR pattern!'},
    'needExactAlarm': {'tr': 'Hassas Zamanlama izni gerekli.',        'en': 'Exact Alarm permission required.'},
    'needDuration':   {'tr': 'Süre 0\'dan büyük olmalı.',            'en': 'Duration must be greater than 0.'},
    'testSent':       {'tr': 'Test sinyali gönderildi!',              'en': 'Test signal sent!'},
    'testFailed':     {'tr': 'Gönderim başarısız!',                   'en': 'Transmission failed!'},
    'savedOk':        {'tr': 'Değişiklikler kaydedildi.',             'en': 'Changes saved.'},
    'profileExists':  {'tr': 'Bu isimde profil var.',                 'en': 'Profile name already exists.'},
    'minOneProfile':  {'tr': 'En az bir profil olmalı.',              'en': 'At least one profile required.'},
    'autostartFail':  {'tr': 'Ayarlar açılamadı. Manuel deneyin.',   'en': 'Could not open settings. Try manually.'},

    // ── Usage statistics ───────────────────────────────────
    'statsTitle':     {'tr': 'Kullanım İstatistikleri',               'en': 'Usage Statistics'},
    'statsTotal':     {'tr': 'Toplam Gönderim',                       'en': 'Total Signals'},
    'statsLast7':     {'tr': 'Son 7 Gün',                             'en': 'Last 7 Days'},
    'statsLast':      {'tr': 'Son Gönderim',                          'en': 'Last Signal'},
    'statsNever':     {'tr': 'Henüz yok',                             'en': 'None yet'},
    'statsSaved':     {'tr': 'Tahmini Kapalı Kalma',                  'en': 'Est. Time Off'},
    'statsSavedNote': {'tr': 'Zamanlanmış her kapatma için ~3 saat varsayılan tahmindir.', 'en': 'Rough estimate: ~3 h assumed per scheduled shutoff.'},
    'statsHours':     {'tr': 'saat',                                  'en': 'h'},
    'statsReset':     {'tr': 'İstatistikleri Sıfırla',                'en': 'Reset Statistics'},
    'statsResetOk':   {'tr': 'İstatistikler sıfırlandı.',             'en': 'Statistics reset.'},

    // ── Profile backup ─────────────────────────────────────
    'backupExport':   {'tr': 'Dışa Aktar',                            'en': 'Export'},
    'backupImport':   {'tr': 'İçe Aktar',                             'en': 'Import'},
    'backupCopied':   {'tr': 'Profiller panoya kopyalandı. Güvenli bir yere yapıştırın.', 'en': 'Profiles copied to clipboard. Paste them somewhere safe.'},
    'backupImportTitle': {'tr': 'Profilleri İçe Aktar',               'en': 'Import Profiles'},
    'backupImportHint':  {'tr': 'Dışa aktarılan JSON metnini buraya yapıştırın', 'en': 'Paste the exported JSON here'},
    'backupPaste':    {'tr': 'Panodan Yapıştır',                      'en': 'Paste from Clipboard'},
    'backupImported': {'tr': 'profil içe aktarıldı.',                 'en': 'profiles imported.'},
    'backupInvalid':  {'tr': 'Geçersiz yedek verisi.',                'en': 'Invalid backup data.'},
  };

  static String get(String key) => _t[key]?[_lang] ?? _t[key]?['tr'] ?? key;
}
