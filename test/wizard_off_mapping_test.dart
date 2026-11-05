import 'package:flutter_test/flutter_test.dart';
import 'package:ir_ac_timer/data/ac_signals.dart';
import 'package:ir_ac_timer/utils/ir_pattern.dart';
import 'package:ir_ac_timer/utils/wizard_off_mapping.dart';

void main() {
  group('resolveWizardSave', () {
    test('an off signal is saved directly under its own name', () {
      final r = resolveWizardSave({
        'name': 'LG OFF',
        'pattern': '9000, 4500',
        'family': 'LG',
        'signalType': 'off',
        'offPattern': '',
      });
      expect(r.kind, WizardSaveKind.direct);
      expect(r.profileName, 'LG OFF');
      expect(r.patternStr, '9000, 4500');
    });

    test('a mode signal with an OFF pattern maps to the OFF code, renamed', () {
      final r = resolveWizardSave({
        'name': 'LG Cool 24',
        'pattern': '1, 2, 3',
        'family': 'LG',
        'signalType': 'mode',
        'offPattern': '9000, 4500, 560',
      });
      expect(r.kind, WizardSaveKind.mappedToOff);
      expect(r.profileName, contains('LG'));
      expect(r.patternStr, '9000, 4500, 560');
    });

    test('a mode signal without an OFF pattern is reported as missing', () {
      final r = resolveWizardSave({
        'name': 'Samsung Cool',
        'pattern': '1, 2, 3',
        'family': 'Samsung',
        'signalType': 'mode',
        'offPattern': '',
      });
      expect(r.kind, WizardSaveKind.missingOff);
    });

    test('a power toggle is saved (with a warning), not rejected', () {
      final r = resolveWizardSave({
        'name': 'Daikin (Set 9)',
        'pattern': '3500, 1750, 430',
        'family': 'Daikin',
        'signalType': 'power_toggle',
        'offPattern': '',
      });
      expect(r.kind, WizardSaveKind.toggle);
      expect(r.profileName, 'Daikin (Set 9)');
      expect(r.patternStr, '3500, 1750, 430');
    });

    test('mapped profile name uses the caller-supplied (localized) suffix', () {
      final r = resolveWizardSave({
        'family': 'LG',
        'signalType': 'mode',
        'offPattern': '1, 2',
      }, offProfileSuffix: 'Timer OFF Profile');
      expect(r.profileName, 'LG (Timer OFF Profile)');
    });

    test(
      'missing signalType defaults to mode (missing-off when no offPattern)',
      () {
        final r = resolveWizardSave({'name': 'Unknown', 'pattern': '1, 2'});
        expect(r.kind, WizardSaveKind.missingOff);
      },
    );
  });

  group('wizard data consistency (AcSignals.wizardSets)', () {
    test('every set uses a known signalType', () {
      for (final set in AcSignals.wizardSets) {
        expect(
          ['off', 'mode', 'power_toggle'],
          contains(set['signalType']),
          reason: set['name'],
        );
      }
    });

    test('every set that can be saved yields a valid IR pattern', () {
      for (final set in AcSignals.wizardSets) {
        final r = resolveWizardSave(set);
        if (r.kind == WizardSaveKind.missingOff) continue;
        expect(tryParseIrPattern(r.patternStr), isNotNull, reason: set['name']);
      }
    });

    test('only mode signals without an OFF code are rejected', () {
      for (final set in AcSignals.wizardSets) {
        final r = resolveWizardSave(set);
        if (r.kind == WizardSaveKind.missingOff) {
          expect(set['signalType'], 'mode', reason: set['name']);
          expect(set['offPattern'], isEmpty, reason: set['name']);
        }
      }
    });
  });
}
