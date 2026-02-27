import 'mani_plugin_platform_interface.dart';

class ManiPlugin {
  /// Returns the current battery level as a percentage (0 to 100)
  Future<int?> getBatteryLevel() {
    return ManiPluginPlatform.instance.getBatteryLevel();
  }

  /// Returns the charging status
  /// Possible values: "charging", "discharging", "full", "unknown"
  Future<String?> getChargingStatus() {
    return ManiPluginPlatform.instance.getChargingStatus();
  }

  /// Returns the battery temperature in Celsius
  /// Note: iOS does not expose temperature — returns null on iOS
  Future<double?> getBatteryTemperature() {
    return ManiPluginPlatform.instance.getBatteryTemperature();
  }

  /// Returns the battery health status (Android only)
  /// Possible values: "good", "overheat", "dead", "over_voltage", "unknown"
  Future<String?> getBatteryHealth() {
    return ManiPluginPlatform.instance.getBatteryHealth();
  }

  /// Returns all battery info at once as a Map
  Future<Map<String, dynamic>?> getAllBatteryInfo() {
    return ManiPluginPlatform.instance.getAllBatteryInfo();
  }
}