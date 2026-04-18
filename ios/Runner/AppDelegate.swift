import Flutter
import UIKit
import GoogleMaps
import ActivityKit

@main
@objc class AppDelegate: FlutterAppDelegate {

    private let CHANNEL = "dynamic_icon_channel"
    let channelName: String = "liveActivityChannel"
    let langChannelName: String = "app_language"

    /// Stores orderId from deep link (Live Activity tap) for cold launches
    private var launchOrderId: Int? = nil

    override func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
    ) -> Bool {

        if let flutterViewController = window?.rootViewController as? FlutterViewController {

            // ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
            // MARK: Dynamic Icon Channel (unchanged)
            // ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
            let methodChannel = FlutterMethodChannel(
                name: CHANNEL,
                binaryMessenger: flutterViewController.binaryMessenger
            )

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

            // ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
            // MARK: Live Activity Channel
            // ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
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
                    liveActivityManager.endLiveActivity(
                        data: call.arguments as? Dictionary<String, Any>,
                        result: result
                    )

                case "getLaunchOrderId":
                    // Return orderId from Live Activity tap (cold launch)
                    result(self.launchOrderId)
                    self.launchOrderId = nil

                default:
                    result(FlutterMethodNotImplemented)
                }
            }

            // Store channel reference in LiveActivityManager for push token callbacks
            if #available(iOS 16.2, *) {
                LiveActivityManager.shared.flutterChannel = liveActivityChannel
                // Restore any running activities from a previous session
                LiveActivityManager.shared.restoreActivities()
            }

            // ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
            // MARK: Language Channel (matches Android langChannel)
            // ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
            let langChannel = FlutterMethodChannel(
                name: langChannelName,
                binaryMessenger: flutterViewController.binaryMessenger
            )

            langChannel.setMethodCallHandler { (call: FlutterMethodCall, result: @escaping FlutterResult) in
                if call.method == "setLanguage" {
                    let lang = call.arguments as? String ?? "en"
                    print("[AppDelegate] Flutter language set to: \(lang)")
                    UserDefaults.standard.set(lang, forKey: "app_lang")
                    result(nil)
                } else {
                    result(FlutterMethodNotImplemented)
                }
            }
        }

        GMSServices.provideAPIKey("AIzaSyCmpQqVhPi4iNiOFqvF9qjBu_srStbDz9Q")
        GeneratedPluginRegistrant.register(with: self)

        return super.application(application, didFinishLaunchingWithOptions: launchOptions)
    }

    // ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
    // MARK: - Deep Link Handling (Live Activity tap)
    // ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

    override func application(
        _ app: UIApplication,
        open url: URL,
        options: [UIApplication.OpenURLOptionsKey: Any] = [:]
    ) -> Bool {
        print("[AppDelegate] Received URL: \(url)")

        if let orderId = parseOrderId(from: url) {
            handleDeepLinkOrderId(orderId)
        }

        return super.application(app, open: url, options: options)
    }

    /// Parse orderId from URLs like: dajajati://order?id=123
    private func parseOrderId(from url: URL) -> Int? {
        guard url.scheme == "dajajati", url.host == "order" else { return nil }
        let components = URLComponents(url: url, resolvingAgainstBaseURL: false)
        let idString = components?.queryItems?.first(where: { $0.name == "id" })?.value
        return idString.flatMap { Int($0) }
    }

    /// Send orderId to Flutter — either immediately or store for cold launch
    private func handleDeepLinkOrderId(_ orderId: Int) {
        print("[AppDelegate] Deep link order_id: \(orderId)")

        if let flutterViewController = window?.rootViewController as? FlutterViewController {
            let channel = FlutterMethodChannel(
                name: channelName,
                binaryMessenger: flutterViewController.binaryMessenger
            )
            channel.invokeMethod("onNotificationTap", arguments: orderId)
        } else {
            // App not yet fully loaded — store for cold launch
            launchOrderId = orderId
        }
    }

    // ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
    // MARK: - Firebase Push Notification Handling
    // ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

    override func application(
        _ application: UIApplication,
        didReceiveRemoteNotification userInfo: [AnyHashable: Any],
        fetchCompletionHandler completionHandler: @escaping (UIBackgroundFetchResult) -> Void
    ) {
        print("[AppDelegate] didReceiveRemoteNotification: \(userInfo)")

        // Handle order notifications natively for Live Activity updates
        if let type = userInfo["type"] as? String, type.lowercased() == "order" {
            if #available(iOS 16.2, *) {
                if let data = userInfo as? [String: Any] {
                    LiveActivityManager.shared.handleOrderPushNotification(data: data)
                }
            }
        }

        // Let Flutter's Firebase plugin also handle the notification
        super.application(application, didReceiveRemoteNotification: userInfo, fetchCompletionHandler: completionHandler)
    }
}
