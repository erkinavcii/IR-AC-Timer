import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:ir_ac_timer/models/device_profile.dart';
import 'package:ir_ac_timer/utils/profile_backup.dart';

void main() {
  group('profile backup', () {
    test('round-trips names, patterns and frequencies', () {
      final original = [
        DeviceProfile(name: 'Bedroom', pattern: [9000, 4500, 560]),
        DeviceProfile(name: 'Office', pattern: [3400, 1700], frequency: 36000),
      ];
      final restored = decodeProfilesBackup(encodeProfilesBackup(original))!;
      expect(restored.map((p) => p.name), ['Bedroom', 'Office']);
      expect(restored[0].pattern, [9000, 4500, 560]);
      expect(restored[1].frequency, 36000);
    });

    test('accepts a bare JSON list of profiles', () {
      final restored =
          decodeProfilesBackup(
            jsonEncode([
              {
                'name': 'Legacy',
                'pattern': [100, 200],
              },
            ]),
          )!;
      expect(restored.single.name, 'Legacy');
      expect(restored.single.frequency, kDefaultCarrierHz);
    });

    test('returns null for non-JSON or unrelated JSON', () {
      expect(decodeProfilesBackup('not json'), isNull);
      expect(decodeProfilesBackup('{"hello": "world"}'), isNull);
      expect(decodeProfilesBackup('[]'), isNull);
    });

    test('skips invalid entries but keeps valid ones', () {
      final restored =
          decodeProfilesBackup(
            jsonEncode([
              {
                'name': '',
                'pattern': [100, 200],
              }, // empty name
              {
                'name': 'Neg',
                'pattern': [100, -5],
              }, // invalid duration
              {
                'name': 'Short',
                'pattern': [100],
              }, // too short
              {
                'name': 'Text',
                'pattern': ['a', 'b'],
              }, // not ints
              {
                'name': 'Good',
                'pattern': [100, 200],
              },
            ]),
          )!;
      expect(restored.map((p) => p.name), ['Good']);
    });

    test('out-of-range frequency falls back to the default', () {
      final restored =
          decodeProfilesBackup(
            jsonEncode([
              {
                'name': 'X',
                'pattern': [100, 200],
                'frequency': 999999,
              },
            ]),
          )!;
      expect(restored.single.frequency, kDefaultCarrierHz);
    });
  });
}
