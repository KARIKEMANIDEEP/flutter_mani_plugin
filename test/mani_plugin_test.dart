import 'package:flutter_test/flutter_test.dart';
import 'package:mani_plugin/mani_plugin.dart';
import 'package:mani_plugin/mani_plugin_platform_interface.dart';
import 'package:mani_plugin/mani_plugin_method_channel.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockManiPluginPlatform
    with MockPlatformInterfaceMixin
    implements ManiPluginPlatform {

  @override
  Future<int?> getBatteryLevel() async => 85;

  @override
  Future<String?> getChargingStatus() async => 'charging';

  @override
  Future<double?> getBatteryTemperature() async => 28.5;

  @override
  Future<String?> getBatteryHealth() async => 'good';

  @override
  Future<Map<String, dynamic>?> getAllBatteryInfo() async => {
    'level': 85,
    'chargingStatus': 'charging',
    'temperature': 28.5,
    'health': 'good',
  };
}

void main() {
  final ManiPluginPlatform initialPlatform = ManiPluginPlatform.instance;

  test('Default instance is MethodChannelManiPlugin', () {
    expect(initialPlatform, isInstanceOf<MethodChannelManiPlugin>());
  });

  test('getBatteryLevel returns 85', () async {
    ManiPlugin plugin = ManiPlugin();
    MockManiPluginPlatform fakePlatform = MockManiPluginPlatform();
    ManiPluginPlatform.instance = fakePlatform;
    expect(await plugin.getBatteryLevel(), 85);
  });

  test('getChargingStatus returns charging', () async {
    ManiPlugin plugin = ManiPlugin();
    MockManiPluginPlatform fakePlatform = MockManiPluginPlatform();
    ManiPluginPlatform.instance = fakePlatform;
    expect(await plugin.getChargingStatus(), 'charging');
  });

  test('getBatteryTemperature returns 28.5', () async {
    ManiPlugin plugin = ManiPlugin();
    MockManiPluginPlatform fakePlatform = MockManiPluginPlatform();
    ManiPluginPlatform.instance = fakePlatform;
    expect(await plugin.getBatteryTemperature(), 28.5);
  });

  test('getBatteryHealth returns good', () async {
    ManiPlugin plugin = ManiPlugin();
    MockManiPluginPlatform fakePlatform = MockManiPluginPlatform();
    ManiPluginPlatform.instance = fakePlatform;
    expect(await plugin.getBatteryHealth(), 'good');
  });

  test('getAllBatteryInfo returns full map', () async {
    ManiPlugin plugin = ManiPlugin();
    MockManiPluginPlatform fakePlatform = MockManiPluginPlatform();
    ManiPluginPlatform.instance = fakePlatform;
    final info = await plugin.getAllBatteryInfo();
    expect(info?['level'], 85);
    expect(info?['chargingStatus'], 'charging');
  });
}