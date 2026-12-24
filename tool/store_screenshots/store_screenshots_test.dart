// Regenerates the Google Play screenshots and feature graphics:
//
//   flutter test tool/store_screenshots/store_screenshots_test.dart
//
// The real MainScreen runs against a fake native side that has an IR emitter,
// so nothing in the pictures is drawn by hand. Lives outside test/, so CI does
// not run it. Output: docs/store/<lang>/.
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ir_ac_timer/l10n/app_strings.dart';
import 'package:ir_ac_timer/main.dart';

const _channel = MethodChannel('com.example.ir_ac_timer/ir');
const _canvas = Size(360, 640); // x3 = 1080 x 1920
const _screen = Size(393, 760);

const _shots = ['countdown', 'active', 'scheduled', 'cycle', 'profiles'];

const _captions = <String, Map<String, (String, String)>>{
  'countdown': {
    'tr': ('Klimayı kapatmayı unutma', 'Süreyi seç, telefonunu bırak, uyu'),
    'en': ('Never leave the AC on', 'Pick a time, put the phone down, sleep'),
  },
  'active': {
    'tr': ('Süre dolunca klima kapanır', 'Sinyal 3 kez gönderilir'),
    'en': ('The AC turns off on time', 'The off signal is sent 3 times'),
  },
  'scheduled': {
    'tr': (
      'Her gece aynı saatte',
      'Bir kez kur, her gün kendiliğinden çalışsın',
    ),
    'en': ('Same time every night', 'Set it once and it repeats daily'),
  },
  'cycle': {
    'tr': (
      'Belli aralıklarla tekrarla',
      'İstersen başlangıç ve bitiş saati ekle',
    ),
    'en': ('Repeat at any interval', 'Add a start and an end time if you like'),
  },
  'profiles': {
    'tr': (
      'Klimanı sihirbazla bul',
      '14 kod setini tek tek dene, çalışanı kaydet',
    ),
    'en': (
      'Find your AC with the wizard',
      'Try 14 code sets and save what works',
    ),
  },
};

const _taglines = {
  'tr': ('Klima Zamanlayıcı', 'Telefonun kumandan olsun'),
  'en': ('IR Sleep Timer', 'Your phone turns the AC off'),
};

Map<String, dynamic>? _task;
String _lang = 'tr';

Future<Object?> _native(MethodCall call) async => switch (call.method) {
  'hasIrEmitter' => true,
  'checkPermissions' => {
    'exactAlarmGranted': true,
    'batteryOptimizationIgnored': true,
    'postNotificationsGranted': true,
  },
  'getTask' => _task == null ? null : jsonEncode(_task),
  'getProfiles' || 'getSelectedProfile' => null,
  'getStats' => '[]',
  'getLanguage' => _lang,
  _ => true,
};

Future<void> _loadFonts() async {
  final root = Platform.environment['FLUTTER_ROOT'];
  if (root == null) throw StateError('FLUTTER_ROOT is not set');
  final dir = '$root/bin/cache/artifacts/material_fonts';
  Future<ByteData> read(String name) async =>
      ByteData.sublistView(await File('$dir/$name').readAsBytes());
  final roboto = FontLoader('Roboto');
  for (final w in ['light', 'regular', 'medium', 'bold', 'black']) {
    roboto.addFont(read('roboto-$w.ttf'));
  }
  await roboto.load();
  await (FontLoader('monospace')..addFont(read('roboto-regular.ttf'))).load();
  await (FontLoader(
    'MaterialIcons',
  )..addFont(read('materialicons-regular.otf'))).load();
}

/// Google Play asks for screenshots without an alpha channel, so write an
/// 8-bit RGB PNG (the canvas is fully opaque).
Uint8List _encodeOpaquePng(Uint8List rgba, int width, int height) {
  final raw = BytesBuilder(copy: false);
  final row = Uint8List(1 + width * 3);
  for (var y = 0; y < height; y++) {
    row[0] = 0; // filter: none
    for (var x = 0; x < width; x++) {
      final src = (y * width + x) * 4;
      row[1 + x * 3] = rgba[src];
      row[2 + x * 3] = rgba[src + 1];
      row[3 + x * 3] = rgba[src + 2];
    }
    raw.add(Uint8List.fromList(row));
  }

  Uint8List chunk(String type, List<int> data) {
    final typeBytes = type.codeUnits;
    final out = BytesBuilder();
    final length = ByteData(4)..setUint32(0, data.length);
    out.add(length.buffer.asUint8List());
    out.add(typeBytes);
    out.add(data);
    final crc = ByteData(4)..setUint32(0, _crc32([...typeBytes, ...data]));
    out.add(crc.buffer.asUint8List());
    return out.toBytes();
  }

  final header = ByteData(13)
    ..setUint32(0, width)
    ..setUint32(4, height)
    ..setUint8(8, 8) // bit depth
    ..setUint8(9, 2) // colour type: RGB
    ..setUint8(10, 0)
    ..setUint8(11, 0)
    ..setUint8(12, 0);
  return (BytesBuilder()
        ..add(const [137, 80, 78, 71, 13, 10, 26, 10])
        ..add(chunk('IHDR', header.buffer.asUint8List()))
        ..add(chunk('IDAT', ZLibCodec(level: 9).encode(raw.toBytes())))
        ..add(chunk('IEND', const [])))
      .toBytes();
}

final List<int> _crcTable = List<int>.generate(256, (n) {
  var c = n;
  for (var k = 0; k < 8; k++) {
    c = (c & 1) != 0 ? 0xEDB88320 ^ (c >> 1) : c >> 1;
  }
  return c;
});

int _crc32(List<int> bytes) {
  var crc = 0xFFFFFFFF;
  for (final b in bytes) {
    crc = _crcTable[(crc ^ b) & 0xFF] ^ (crc >> 8);
  }
  return crc ^ 0xFFFFFFFF;
}

ThemeData _theme() => ThemeData(
  brightness: Brightness.dark,
  scaffoldBackgroundColor: AppColors.bg,
  colorScheme: const ColorScheme.dark(
    primary: AppColors.accent,
    secondary: AppColors.accent,
    surface: AppColors.surface,
    error: AppColors.danger,
  ),
  useMaterial3: true,
  fontFamily: 'Roboto',
);

const _backdrop = BoxDecoration(
  gradient: RadialGradient(
    center: Alignment(0, -0.75),
    radius: 1.3,
    colors: [Color(0xFF163B63), Color(0xFF0B1328), Color(0xFF05050A)],
    stops: [0, 0.5, 1],
  ),
);

class _Frame extends StatelessWidget {
  const _Frame({required this.caption, required this.child});
  final (String, String) caption;
  final Widget child;

  @override
  Widget build(BuildContext context) => Container(
    width: _canvas.width,
    height: _canvas.height,
    decoration: _backdrop,
    child: Column(
      children: [
        SizedBox(
          height: 128,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FittedBox(
                  child: Text(
                    caption.$1,
                    style: const TextStyle(
                      fontSize: 27,
                      fontWeight: FontWeight.w900,
                      color: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                FittedBox(
                  child: Text(
                    caption.$2,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFFB9D7EE),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        Expanded(
          child: OverflowBox(
            alignment: Alignment.topCenter,
            maxHeight: double.infinity,
            child: Container(
              width: 296,
              padding: const EdgeInsets.all(5),
              decoration: BoxDecoration(
                color: const Color(0xFF23233A),
                borderRadius: BorderRadius.circular(36),
                boxShadow: const [
                  BoxShadow(color: Color(0x5500D4FF), blurRadius: 40),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(31),
                child: FittedBox(
                  child: SizedBox.fromSize(size: _screen, child: child),
                ),
              ),
            ),
          ),
        ),
      ],
    ),
  );
}

class _FeatureGraphic extends StatelessWidget {
  const _FeatureGraphic(this.lang, this.icon);
  final String lang;
  final ImageProvider icon;

  @override
  Widget build(BuildContext context) {
    final (name, line) = _taglines[lang]!;
    return Container(
      width: 512,
      height: 250,
      decoration: _backdrop,
      padding: const EdgeInsets.symmetric(horizontal: 36),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(30),
            child: Image(image: icon, width: 132, height: 132),
          ),
          const SizedBox(width: 28),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'AC Timer',
                  style: TextStyle(
                    fontSize: 46,
                    fontWeight: FontWeight.w900,
                    color: Colors.white,
                    height: 1.1,
                  ),
                ),
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: AppColors.accent,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  line,
                  style: const TextStyle(
                    fontSize: 17,
                    color: Color(0xFFB9D7EE),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

Future<void> _save(
  WidgetTester tester,
  GlobalKey key,
  String path,
  double r,
) => tester.runAsync(() async {
  final box = key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
  final image = await box.toImage(pixelRatio: r);
  final data = await image.toByteData();
  File(path)
    ..parent.createSync(recursive: true)
    ..writeAsBytesSync(
      _encodeOpaquePng(data!.buffer.asUint8List(), image.width, image.height),
    );
});

Map<String, dynamic>? _taskFor(String shot) {
  if (shot != 'active') return null;
  final now = DateTime.now();
  return {
    'mode': 'countdown',
    'scheduledTime': now
        .subtract(const Duration(minutes: 17))
        .millisecondsSinceEpoch,
    'oneTimeEpochMillis': now
        .add(const Duration(minutes: 42, seconds: 19))
        .millisecondsSinceEpoch,
  };
}

void main() {
  for (final lang in ['tr', 'en']) {
    testWidgets('store images $lang', (tester) async {
      debugDisableShadows = false;
      await tester.runAsync(_loadFonts);
      _lang = lang;
      AppStrings.setLang(lang);
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        _channel,
        _native,
      );
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(600, 700);
      addTearDown(tester.view.reset);

      for (final (i, shot) in _shots.indexed) {
        _task = _taskFor(shot);
        final key = GlobalKey();
        await tester.pumpWidget(
          MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: _theme(),
            home: Scaffold(
              body: Center(
                child: RepaintBoundary(
                  key: key,
                  child: _Frame(
                    caption: _captions[shot]![lang]!,
                    child: MediaQuery(
                      data: const MediaQueryData(
                        size: _screen,
                        padding: EdgeInsets.only(top: 20),
                      ),
                      child: const MainScreen(),
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
        for (var s = 0; s < 3; s++) {
          await tester.pump(const Duration(seconds: 1));
        }
        if (shot == 'scheduled' || shot == 'cycle') {
          await tester.tap(find.text(AppStrings.get(shot)));
          await tester.pump();
          await tester.pump(const Duration(seconds: 1));
          await tester.pump(const Duration(seconds: 1));
        }
        if (shot == 'profiles') {
          final header = find.text(AppStrings.get('irManagement'));
          await tester.ensureVisible(header);
          await tester.pump(const Duration(seconds: 1));
          await tester.tap(header);
          await tester.pump(const Duration(seconds: 1));
          await Scrollable.ensureVisible(
            tester.element(header),
            alignment: 0.03,
          );
          await tester.pump(const Duration(seconds: 1));
        }
        await _save(
          tester,
          key,
          'docs/store/$lang/${(i + 1).toString().padLeft(2, '0')}_$shot.png',
          3,
        );
        await tester.pumpWidget(const SizedBox());
      }

      final icon = MemoryImage(File('docs/app_icon_512.png').readAsBytesSync());
      final key = GlobalKey();
      await tester.pumpWidget(
        MaterialApp(
          theme: _theme(),
          home: Material(
            child: Center(
              child: RepaintBoundary(
                key: key,
                child: _FeatureGraphic(lang, icon),
              ),
            ),
          ),
        ),
      );
      await tester.runAsync(() => precacheImage(icon, key.currentContext!));
      await tester.pump();
      await _save(tester, key, 'docs/store/$lang/feature_graphic.png', 2);
      debugDisableShadows = true;
      expect(tester.takeException(), isNull);
    });
  }
}
