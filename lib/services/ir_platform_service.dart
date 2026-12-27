import 'dart:convert';

import 'package:flutter/services.dart';

import '../models/device_profile.dart';

/// Permission state reported by the native side.
class AppPermissions {
  final bool exactAlarmGranted;
  final bool batteryOptimizationIgnored;
  final bool postNotificationsGranted;

  const AppPermissions({
    required this.exactAlarmGranted,
    required this.batteryOptimizationIgnored,
    required this.postNotificationsGranted,
  });
}

/// The single Dart-side wrapper around the native MethodChannel.
/// All platform calls go through here so the channel name and argument
/// shapes live in exactly one place.
class IrPlatformService {
  static const MethodChannel _channel = MethodChannel(
    'com.example.ir_ac_timer/ir',
  );

  Future<bool> hasIrEmitter() async =>
      await _channel.invokeMethod('hasIrEmitter') as bool? ?? false;

  Future<AppPermissions> checkPermissions() async {
    final Map<dynamic, dynamic>? perms = await _channel.invokeMethod(
      'checkPermissions',
    );
    return AppPermissions(
      exactAlarmGranted: perms?['exactAlarmGranted'] ?? false,
      batteryOptimizationIgnored: perms?['batteryOptimizationIgnored'] ?? false,
      postNotificationsGranted: perms?['postNotificationsGranted'] ?? false,
    );
  }

  Future<void> requestExactAlarmPermission() =>
      _channel.invokeMethod('requestExactAlarmPermission');

  Future<void> requestIgnoreBatteryOptimizations() =>
      _channel.invokeMethod('requestIgnoreBatteryOptimizations');

  /// Opens this app's notification settings page so the user can grant the
  /// permission even after a permanent denial (a runtime prompt can't).
  Future<void> openNotificationSettings() =>
      _channel.invokeMethod('openNotificationSettings');

  Future<bool> openAutostartSettings() async =>
      await _channel.invokeMethod('openAutostartSettings') as bool? ?? false;

  Future<bool> scheduleTask(Map<String, dynamic> args) async =>
      await _channel.invokeMethod('scheduleTask', args) as bool? ?? false;

  Future<void> cancelTask() => _channel.invokeMethod('cancelTask');

  Future<Map<String, dynamic>?> getTask() async {
    final String? taskStr = await _channel.invokeMethod('getTask');
    if (taskStr == null) return null;
    return jsonDecode(taskStr) as Map<String, dynamic>;
  }

  Future<bool> transmitIr(
    List<int> pattern, {
    int frequency = kDefaultCarrierHz,
  }) async =>
      await _channel.invokeMethod('transmitIr', {
            'pattern': pattern,
            'frequency': frequency,
          })
          as bool? ??
      false;

  Future<List<DeviceProfile>> getProfiles() async {
    final String? profilesJsonStr = await _channel.invokeMethod('getProfiles');
    if (profilesJsonStr == null || profilesJsonStr.isEmpty) return [];
    final List<dynamic> decoded = jsonDecode(profilesJsonStr);
    return decoded.map((e) => DeviceProfile.fromJson(e)).toList();
  }

  Future<void> saveProfiles(List<DeviceProfile> profiles) =>
      _channel.invokeMethod('saveProfiles', {
        'profiles': jsonEncode(profiles.map((e) => e.toJson()).toList()),
      });

  Future<String?> getSelectedProfileName() =>
      _channel.invokeMethod('getSelectedProfile');

  Future<void> saveSelectedProfileName(String name) =>
      _channel.invokeMethod('saveSelectedProfile', {'name': name});

  Future<String> getLanguage() async =>
      await _channel.invokeMethod('getLanguage') as String? ?? 'tr';

  Future<void> setLanguage(String lang) =>
      _channel.invokeMethod('setLanguage', {'lang': lang});

  /// The countdown the user started last, in minutes; 0 when there is none.
  Future<int> getLastCountdownMinutes() async =>
      await _channel.invokeMethod('getLastCountdownMinutes') as int? ?? 0;

  Future<void> saveLastCountdownMinutes(int minutes) =>
      _channel.invokeMethod('saveLastCountdownMinutes', {'minutes': minutes});

  Future<List<dynamic>> getStats() async {
    final String raw =
        await _channel.invokeMethod('getStats') as String? ?? '[]';
    return jsonDecode(raw) as List<dynamic>;
  }

  Future<void> resetStats() => _channel.invokeMethod('resetStats');
}
