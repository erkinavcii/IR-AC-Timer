import 'dart:convert';

import '../models/device_profile.dart';
import 'ir_pattern.dart';

/// Marker so an import can tell an AC Timer backup from arbitrary JSON.
const String kBackupFormat = 'ir_ac_timer.profiles';
const int kBackupVersion = 1;

/// Serializes profiles into a self-describing, pretty-printed JSON backup.
String encodeProfilesBackup(List<DeviceProfile> profiles) {
  return const JsonEncoder.withIndent('  ').convert({
    'format': kBackupFormat,
    'version': kBackupVersion,
    'profiles': profiles.map((p) => p.toJson()).toList(),
  });
}

/// Parses a backup produced by [encodeProfilesBackup] (or a bare JSON list
/// of profiles). Returns null when nothing valid can be recovered.
///
/// Every profile is validated: a non-empty name, an IR pattern that passes
/// the same checks as manual entry, and a carrier frequency in range
/// (an out-of-range or missing frequency falls back to the default).
/// Invalid entries are skipped rather than failing the whole import.
List<DeviceProfile>? decodeProfilesBackup(String input) {
  final dynamic decoded;
  try {
    decoded = jsonDecode(input.trim());
  } catch (_) {
    return null;
  }

  final List<dynamic>? rawList;
  if (decoded is Map && decoded['format'] == kBackupFormat) {
    final p = decoded['profiles'];
    rawList = p is List ? p : null;
  } else if (decoded is List) {
    rawList = decoded;
  } else {
    rawList = null;
  }
  if (rawList == null) return null;

  final result = <DeviceProfile>[];
  for (final raw in rawList) {
    final profile = _validProfile(raw);
    if (profile != null) result.add(profile);
  }
  return result.isEmpty ? null : result;
}

DeviceProfile? _validProfile(dynamic raw) {
  if (raw is! Map) return null;
  final name = raw['name'];
  final pattern = raw['pattern'];
  if (name is! String || name.trim().isEmpty || pattern is! List) return null;
  if (pattern.any((v) => v is! int)) return null;

  // Reuse the manual-entry validator so imports obey the same bounds.
  final validated = tryParseIrPattern(formatIrPattern(pattern.cast<int>()));
  if (validated == null) return null;

  final freqRaw = raw['frequency'];
  final frequency =
      freqRaw is int && freqRaw >= kMinCarrierHz && freqRaw <= kMaxCarrierHz
          ? freqRaw
          : kDefaultCarrierHz;

  return DeviceProfile(
    name: name.trim(),
    pattern: validated,
    frequency: frequency,
  );
}
