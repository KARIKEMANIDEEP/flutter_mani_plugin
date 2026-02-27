import 'package:plugin_platform_interface/plugin_platform_interface.dart';
import 'mani_plugin_method_channel.dart';

abstract class ManiPluginPlatform extends PlatformInterface {
  ManiPluginPlatform() : super(token: _token);

  static final Object _token = Object();

  static ManiPluginPlatform _instance = MethodChannelManiPlugin();

  static ManiPluginPlatform get instance => _instance;

  static set instance(ManiPluginPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<int?> getBatteryLevel() {
    throw UnimplementedError('getBatteryLevel() has not been implemented.');
  }

  Future<String?> getChargingStatus() {
    throw UnimplementedError('getChargingStatus() has not been implemented.');
  }

  Future<double?> getBatteryTemperature() {
    throw UnimplementedError('getBatteryTemperature() has not been implemented.');
  }

  Future<String?> getBatteryHealth() {
    throw UnimplementedError('getBatteryHealth() has not been implemented.');
  }

  Future<Map<String, dynamic>?> getAllBatteryInfo() {
    throw UnimplementedError('getAllBatteryInfo() has not been implemented.');
  }
}