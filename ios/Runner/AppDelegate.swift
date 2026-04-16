import Flutter
import UIKit
import GoogleMaps
import ActivityKit

@main
@objc class AppDelegate: FlutterAppDelegate {

    private let CHANNEL = "dynamic_icon_channel"
    let channelName: String = "liveActivityChannel"

    override func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
    ) -> Bool {

        if let flutterViewController = window?.rootViewController as? FlutterViewController {

            // Dynamic Icon Channel
            let methodChannel = FlutterMethodChannel(
                name: CHANNEL,
                binaryMessenger: flutterViewController.binaryMessenger
            )
            let liveActivityChannel = FlutterMethodChannel(
                        name: channelName,
                        binaryMessenger: flutterViewController.binaryMessenger
                    )

            liveActivityChannel.setMethodCallHandler { (call: FlutterMethodCall, result: @escaping FlutterResult) in
                        print("[AppDelegate] Live Activity channel received method: \(call.method)")
                        print("[AppDelegate] Live Activity channel arguments: \(String(describing: call.arguments))")
                        
                        guard #available(iOS 16.2, *) else {
                            let msg = "Live Activities require iOS 16.2 or later"
                            print("[AppDelegate] ERROR: \(msg)")
                            result(FlutterError(code: "UNSUPPORTED_OS", message: msg, details: nil))
                            return
                        }
                        
                        let liveActivityManager = LiveActivityManager.shared
                        
                        switch call.method {
                        case "startLiveActivity":
                            liveActivityManager.startLiveActivity(
                                data: call.arguments as? Dictionary<String, Any>,
                                result: result
                            )

                        case "updateLiveActivity":
                            liveActivityManager.updateLiveActivity(
                                data: call.arguments as? Dictionary<String, Any>,
                                result: result
                            )

                        case "endLiveActivity":
                            liveActivityManager.endLiveActivity(result: result)

                        default:
                            result(FlutterMethodNotImplemented)
                        }
                    }

            methodChannel.setMethodCallHandler { (call: FlutterMethodCall, result: @escaping FlutterResult) in

                guard call.method == "changeIcon" else {
                    result(FlutterMethodNotImplemented)
                    return
                }

                let iconName = call.arguments as? String
                let finalIconName: String? = (iconName == nil || iconName == "AppIcon") ? nil : iconName

                guard UIApplication.shared.supportsAlternateIcons else {
                    result(FlutterError(
                        code: "NOT_SUPPORTED",
                        message: "Alternate icons not supported on this device",
                        details: nil
                    ))
                    return
                }

                if UIApplication.shared.alternateIconName == finalIconName {
                    result(true)
                    return
                }

                UIApplication.shared.setAlternateIconName(finalIconName) { error in
                    if let error = error {
                        result(FlutterError(
                            code: "ICON_CHANGE_FAILED",
                            message: error.localizedDescription,
                            details: nil
                        ))
                    } else {
                        result(true)
                    }
                }
            }
        }

        GMSServices.provideAPIKey("AIzaSyCmpQqVhPi4iNiOFqvF9qjBu_srStbDz9Q")
        GeneratedPluginRegistrant.register(with: self)

        return super.application(application, didFinishLaunchingWithOptions: launchOptions)
    }
}
