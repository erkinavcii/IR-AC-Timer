// Pure decision logic for saving a "Find My AC" wizard result.
//
// Smart Off-Mapping: when the user confirms a mode/temp signal, the
// family's verified Power OFF code (if any) is saved instead, so the
// nightly timer reliably turns the AC off.

enum WizardSaveKind {
  /// The confirmed signal is itself an OFF code — save as-is.
  direct,

  /// The confirmed signal is a power toggle (same code for ON and OFF).
  /// It is the only power control available for these families, so it is
  /// saved, but the user is warned that a timer fire will turn the AC ON
  /// if it is already off.
  toggle,

  /// A mode signal was confirmed and the family has a verified OFF code —
  /// save that OFF code under a renamed profile.
  mappedToOff,

  /// A mode signal was confirmed but no verified OFF code exists for the
  /// family — warn instead of saving.
  missingOff,
}

class WizardSaveResolution {
  final WizardSaveKind kind;
  final String profileName;
  final String patternStr;

  const WizardSaveResolution({
    required this.kind,
    required this.profileName,
    required this.patternStr,
  });
}

/// [offProfileSuffix] is appended to the family name when a mode signal is
/// mapped to the family's OFF code (localized by the caller).
WizardSaveResolution resolveWizardSave(
  Map<String, String> set, {
  String offProfileSuffix = 'Timer OFF Profile',
}) {
  final rawName = set['name'] ?? 'Wizard Profile';
  final patternStr = set['pattern'] ?? '';
  final family = set['family'] ?? 'Unknown';
  final signalType = set['signalType'] ?? 'mode';
  final offPatternStr = set['offPattern'] ?? '';

  switch (signalType) {
    case 'off':
      return WizardSaveResolution(
        kind: WizardSaveKind.direct,
        profileName: rawName,
        patternStr: patternStr,
      );
    case 'power_toggle':
      return WizardSaveResolution(
        kind: WizardSaveKind.toggle,
        profileName: rawName,
        patternStr: patternStr,
      );
  }

  if (offPatternStr.isNotEmpty) {
    return WizardSaveResolution(
      kind: WizardSaveKind.mappedToOff,
      profileName: '$family ($offProfileSuffix)',
      patternStr: offPatternStr,
    );
  }
  return WizardSaveResolution(
    kind: WizardSaveKind.missingOff,
    profileName: rawName,
    patternStr: patternStr,
  );
}
