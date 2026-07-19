import UIKit
import Flutter

@UIApplicationMain
@objc class GeneratedPluginRegistrant: NSObject {
}

func application(
  _ application: UIApplication,
  didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
) -> Bool {
  let controller = window?.rootViewController as! FlutterViewController
  let batteryChannel = FlutterMethodChannel(name: "com.example.battery",
                                              binaryMessenger: controller.binaryMessenger)
  batteryChannel.setMethodCallHandler { (call: FlutterMethodCall, result: @escaping FlutterResult) -> Void in
    switch call.method {
    case "getBatteryLevel":
      result(getBatteryLevel())
    default:
      result(FlutterMethodNotImplemented)
    }
  }
  return true
}

private func getBatteryLevel() -> Int {
  let device = UIDevice.current
  device.isBatteryMonitoringEnabled = true
  if device.batteryState == UIDevice.BatteryState.unknown {
    return -1
  } else {
    return Int(device.batteryLevel * 100)
  }
}
