import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'mani_plugin_platform_interface.dart';

class MethodChannelManiPlugin extends ManiPluginPlatform {
  @visibleForTesting
  final methodChannel = const MethodChannel('mani_plugin');

  @override
  Future<int?> getBatteryLevel() async {
    final int? level = await methodChannel.invokeMethod<int>('getBatteryLevel');
    return level;
  }

  @override
  Future<String?> getChargingStatus() async {
    final String? status = await methodChannel.invokeMethod<String>('getChargingStatus');
    return status;
  }

  @override
  Future<double?> getBatteryTemperature() async {
    final double? temp = await methodChannel.invokeMethod<double>('getBatteryTemperature');
    return temp;
  }

  @override
  Future<String?> getBatteryHealth() async {
    final String? health = await methodChannel.invokeMethod<String>('getBatteryHealth');
    return health;
  }

  @override
  Future<Map<String, dynamic>?> getAllBatteryInfo() async {
    final Map<dynamic, dynamic>? result =
    await methodChannel.invokeMethod<Map<dynamic, dynamic>>('getAllBatteryInfo');
    return result?.cast<String, dynamic>();
  }
}