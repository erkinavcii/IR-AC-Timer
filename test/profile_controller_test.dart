import 'package:flutter_test/flutter_test.dart';
import 'package:ir_ac_timer/controllers/profile_controller.dart';
import 'package:ir_ac_timer/models/device_profile.dart';
import 'package:ir_ac_timer/services/ir_platform_service.dart';

/// In-memory stand-in for the native profile store.
class _FakeService implements IrPlatformService {
  List<DeviceProfile> stored = [];
  String? selectedName;
  int saveCount = 0;

  @override
  Future<List<DeviceProfile>> getProfiles() async => List.of(stored);

  @override
  Future<void> saveProfiles(List<DeviceProfile> profiles) async {
    stored = List.of(profiles);
    saveCount++;
  }

  @override
  Future<String?> getSelectedProfileName() async => selectedName;

  @override
  Future<void> saveSelectedProfileName(String name) async =>
      selectedName = name;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  late _FakeService service;
  late ProfileController controller;

  setUp(() {
    service = _FakeService();
    controller = ProfileController(service);
  });

  tearDown(() => controller.dispose());

  test('first load seeds and persists the default presets', () async {
    await controller.load();
    expect(controller.profiles.length, DeviceProfile.defaultPresets.length);
    expect(service.stored.length, DeviceProfile.defaultPresets.length);
    expect(controller.selectedProfile, isNotNull);
  });

  test('a deleted profile can be put back where it was', () async {
    service.stored = [
      DeviceProfile(name: 'A', pattern: [1, 2]),
      DeviceProfile(name: 'B', pattern: [3, 4]),
      DeviceProfile(name: 'C', pattern: [5, 6]),
    ];
    await controller.load();
    final b = controller.profiles[1];
    expect(await controller.delete(b), isNull);
    expect(controller.profiles.map((p) => p.name), ['A', 'C']);

    await controller.restore(b, 1);
    expect(controller.profiles.map((p) => p.name), ['A', 'B', 'C']);
    expect(controller.selectedProfile!.name, 'B');
    expect(service.stored.length, 3);

    // A second tap on Undo must not add it twice.
    await controller.restore(b, 1);
    expect(controller.profiles.length, 3);
  });

  test('load restores the previously selected profile', () async {
    service.stored = [
      DeviceProfile(name: 'A', pattern: [1, 2]),
      DeviceProfile(name: 'B', pattern: [3, 4]),
    ];
    service.selectedName = 'B';
    await controller.load();
    expect(controller.selectedProfile!.name, 'B');
    expect(controller.patternController.text, '3, 4');
  });

  test('adding a duplicate name (case-insensitive) is refused', () async {
    service.stored = [
      DeviceProfile(name: 'Bedroom', pattern: [1, 2]),
    ];
    await controller.load();
    expect(await controller.add('bedroom', [5, 6]), 'profileExists');
    expect(controller.profiles.length, 1);
  });

  test('the last remaining profile cannot be deleted', () async {
    service.stored = [
      DeviceProfile(name: 'Only', pattern: [1, 2]),
    ];
    await controller.load();
    expect(
      await controller.delete(controller.profiles.single),
      'minOneProfile',
    );
  });

  test('saveChangesToCurrent rejects an invalid pattern', () async {
    await controller.load();
    controller.patternController.text = '100, abc';
    expect(await controller.saveChangesToCurrent(), 'invalidPattern');
  });

  test('wizard upsert keeps an existing custom frequency', () async {
    service.stored = [
      DeviceProfile(name: 'Daikin', pattern: [1, 2], frequency: 36000),
    ];
    await controller.load();
    await controller.upsert('daikin', [7, 8]);
    final p = controller.profiles.single;
    expect(p.pattern, [7, 8]);
    expect(p.frequency, 36000);
  });

  test('importProfiles merges by name and keeps the selection', () async {
    service.stored = [
      DeviceProfile(name: 'A', pattern: [1, 2]),
      DeviceProfile(name: 'B', pattern: [3, 4]),
    ];
    service.selectedName = 'B';
    await controller.load();

    final count = await controller.importProfiles([
      DeviceProfile(name: 'a', pattern: [9, 9], frequency: 40000), // replaces A
      DeviceProfile(name: 'C', pattern: [5, 6]), // new
    ]);

    expect(count, 2);
    expect(controller.profiles.map((p) => p.name), ['a', 'B', 'C']);
    expect(controller.profiles.first.frequency, 40000);
    expect(controller.selectedProfile!.name, 'B');
  });
}
