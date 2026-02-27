import Flutter
import UIKit

public class ManiPluginPlugin: NSObject, FlutterPlugin {

  public static func register(with registrar: FlutterPluginRegistrar) {
    let channel = FlutterMethodChannel(
      name: "mani_plugin",
      binaryMessenger: registrar.messenger()
    )
    let instance = ManiPluginPlugin()
    registrar.addMethodCallDelegate(instance, channel: channel)
  }

  public func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
    switch call.method {
    case "getBatteryLevel":
      result(getBatteryLevel())
    case "getChargingStatus":
      result(getChargingStatus())
    case "getBatteryTemperature":
      result(nil)
    case "getBatteryHealth":
      result(nil)
    case "getAllBatteryInfo":
      result(getAllBatteryInfo())
    default:
      result(FlutterMethodNotImplemented)
    }
  }

  private func getBatteryLevel() -> Int {
    UIDevice.current.isBatteryMonitoringEnabled = true
    let level = UIDevice.current.batteryLevel
    if level < 0 { return -1 }
    return Int(level * 100)
  }

  private func getChargingStatus() -> String {
    UIDevice.current.isBatteryMonitoringEnabled = true
    switch UIDevice.current.batteryState {
    case .charging:  return "charging"
    case .full:      return "full"
    case .unplugged: return "discharging"
    default:         return "unknown"
    }
  }

  private func getAllBatteryInfo() -> [String: Any?] {
    return [
      "level":          getBatteryLevel(),
      "chargingStatus": getChargingStatus(),
      "temperature":    nil,
      "health":         nil
    ]
  }
}