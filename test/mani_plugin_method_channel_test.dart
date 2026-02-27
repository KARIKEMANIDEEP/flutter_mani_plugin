import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mani_plugin/mani_plugin_method_channel.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  MethodChannelManiPlugin platform = MethodChannelManiPlugin();
  const MethodChannel channel = MethodChannel('mani_plugin');

  setUp(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (MethodCall methodCall) async {
      switch (methodCall.method) {
        case 'getBatteryLevel':
          return 85;
        case 'getChargingStatus':
          return 'charging';
        case 'getBatteryTemperature':
          return 28.5;
        case 'getBatteryHealth':
          return 'good';
        case 'getAllBatteryInfo':
          return {
            'level': 85,
            'chargingStatus': 'charging',
            'temperature': 28.5,
            'health': 'good',
          };
        default:
          return null;
      }
    });
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, null);
  });

  test('getBatteryLevel', () async {
    expect(await platform.getBatteryLevel(), 85);
  });

  test('getChargingStatus', () async {
    expect(await platform.getChargingStatus(), 'charging');
  });

  test('getBatteryTemperature', () async {
    expect(await platform.getBatteryTemperature(), 28.5);
  });

  test('getBatteryHealth', () async {
    expect(await platform.getBatteryHealth(), 'good');
  });

  test('getAllBatteryInfo', () async {
    final info = await platform.getAllBatteryInfo();
    expect(info?['level'], 85);
    expect(info?['health'], 'good');
  });
}