import 'package:flutter/widgets.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ir_ac_timer/l10n/app_strings.dart';
import 'package:ir_ac_timer/main.dart';

const _channel = MethodChannel('com.example.ir_ac_timer/ir');

/// Fake native side: records calls and answers like a phone with no active
/// task. [hasIr] toggles whether the device reports an IR emitter.
class _FakeNative {
  bool hasIr = true;
  final calls = <MethodCall>[];

  Future<Object?> handle(MethodCall call) async {
    calls.add(call);
    switch (call.method) {
      case 'hasIrEmitter':
        return hasIr;
      case 'checkPermissions':
        return {
          'exactAlarmGranted': true,
          'batteryOptimizationIgnored': true,
          'postNotificationsGranted': true,
        };
      case 'getTask':
      case 'getProfiles':
      case 'getSelectedProfile':
        return null;
      case 'getStats':
        return '[]';
      case 'getLanguage':
        return 'tr';
      default:
        return true;
    }
  }
}

void main() {
  late _FakeNative native;

  setUp(() {
    native = _FakeNative();
    AppStrings.setLang('tr');
    MyApp.langNotifier.value = 'tr';
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(_channel, native.handle);
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(_channel, null);
  });

  /// Pumps past the 2.4s splash + 0.6s fade into MainScreen.
  Future<void> openMainScreen(WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pump(const Duration(milliseconds: 2500));
    await tester.pump(const Duration(milliseconds: 700));
  }

  /// MainScreen polls every 5s; tearing the tree down cancels its timers.
  Future<void> closeApp(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox());
    await tester.pump();
  }

  testWidgets('splash navigates to MainScreen, which loads native status', (
    tester,
  ) async {
    await openMainScreen(tester);

    expect(find.byType(MainScreen), findsOneWidget);
    expect(find.text(AppStrings.get('startTimer')), findsOneWidget);
    final methods = native.calls.map((c) => c.method);
    expect(
      methods,
      containsAll(['hasIrEmitter', 'checkPermissions', 'getTask']),
    );
    // No saved profiles → defaults are seeded and persisted.
    expect(methods, contains('saveProfiles'));

    await closeApp(tester);
  });

  testWidgets('starting a timer without an IR emitter is blocked', (
    tester,
  ) async {
    native.hasIr = false;
    await openMainScreen(tester);

    final start = find.text(AppStrings.get('startTimer'));
    await tester.ensureVisible(start);
    await tester.tap(start);
    await tester.pump();

    expect(find.text(AppStrings.get('needIrEmitter')), findsOneWidget);
    expect(native.calls.map((c) => c.method), isNot(contains('scheduleTask')));

    await closeApp(tester);
  });

  testWidgets('language toggle switches the UI and persists the choice', (
    tester,
  ) async {
    await openMainScreen(tester);

    await tester.tap(find.bySemanticsLabel(AppStrings.get('languageToggle')));
    await tester.pump();

    expect(AppStrings.lang, 'en');
    expect(find.text('START TIMER'), findsOneWidget);
    final setLang = native.calls.where((c) => c.method == 'setLanguage');
    expect(setLang.single.arguments, {'lang': 'en'});

    await closeApp(tester);
  });
}
