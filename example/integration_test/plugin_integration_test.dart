import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:mani_plugin/mani_plugin.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('getBatteryLevel test', (WidgetTester tester) async {
    final ManiPlugin plugin = ManiPlugin();
    final int? level = await plugin.getBatteryLevel();
    // Battery level should be between 0 and 100
    expect(level, isNotNull);
    expect(level! >= 0 && level <= 100, true);
  });

  testWidgets('getChargingStatus test', (WidgetTester tester) async {
    final ManiPlugin plugin = ManiPlugin();
    final String? status = await plugin.getChargingStatus();
    expect(status, isNotNull);
    expect(
      ['charging', 'discharging', 'full', 'not_charging', 'unknown']
          .contains(status),
      true,
    );
  });

  testWidgets('getAllBatteryInfo test', (WidgetTester tester) async {
    final ManiPlugin plugin = ManiPlugin();
    final Map<String, dynamic>? info = await plugin.getAllBatteryInfo();
    expect(info, isNotNull);
    expect(info!.containsKey('level'), true);
    expect(info.containsKey('chargingStatus'), true);
  });
}