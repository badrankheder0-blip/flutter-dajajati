//
//  LiveActivityManager.swift
//  Runner
//
//  Created by يزن الشيخ on 21/03/2026.
//

import Foundation
import ActivityKit
import Flutter

// MARK: - Order Status (matches Android OrderStatus enum)

enum OrderStatus: String {
    case pendingfromcashier
    case pendingfromcustomercare
    case rejected
    case approved
    case inkitchen
    case outfordelivery
    case delivered
    case readytopickup

    var progress: Int {
        switch self {
        case .pendingfromcashier:      return 50
        case .pendingfromcustomercare: return 25
        case .rejected:               return 0
        case .approved:               return 50
        case .inkitchen:              return 50
        case .outfordelivery:         return 75
        case .delivered:              return 100
        case .readytopickup:          return 75
        }
    }

    /// Whether this status implies a pickup order
    var isPickupStatus: Bool {
        return self == .readytopickup
    }
}

// MARK: - LiveActivityManager

@available(iOS 16.2, *)
class LiveActivityManager {
    static let shared = LiveActivityManager()

    /// Active Live Activities keyed by orderId (like Android's activeOrders map)
    private var activeActivities: [Int: Activity<LiveActivityWidgetAttributes>] = [:]

    /// Current content state for each order — used for partial updates
    private var currentStates: [Int: LiveActivityWidgetAttributes.ContentState] = [:]

    // MARK: - Flutter MethodChannel reference (set from AppDelegate)
    var flutterChannel: FlutterMethodChannel?

    // MARK: - Init — Restore surviving activities after app restart

    private init() {
        // iOS keeps Live Activities alive even if the app process dies.
        // Re-populate our in-memory maps so update/end calls don't fail.
        for activity in Activity<LiveActivityWidgetAttributes>.activities {
            let orderId = activity.attributes.orderId
            activeActivities[orderId] = activity
            currentStates[orderId] = activity.content.state
            print("[LiveActivityManager] 🔄 init: restored activity for order \(orderId)")
        }
        print("[LiveActivityManager] init: \(activeActivities.count) activities restored")
    }

    // MARK: - Read saved language from UserDefaults

    private var savedLang: String {
        return UserDefaults.standard.string(forKey: "app_lang") ?? "en"
    }

    // MARK: - Start Live Activity

    func startLiveActivity(data: [String: Any]?, result: @escaping FlutterResult) {
        print("[LiveActivityManager] startLiveActivity called with data: \(String(describing: data))")

        guard ActivityAuthorizationInfo().areActivitiesEnabled else {
            let msg = "Live Activities are not enabled on this device"
            print("[LiveActivityManager] ERROR: \(msg)")
            result(FlutterError(code: "LIVE_ACTIVITY_DISABLED", message: msg, details: nil))
            return
        }

        guard let info = data else {
            let msg = "No data provided to startLiveActivity"
            print("[LiveActivityManager] ERROR: \(msg)")
            result(FlutterError(code: "INVALID_DATA", message: msg, details: nil))
            return
        }

        let orderId = info["orderId"] as? Int ?? 0
        let title   = info["title"]   as? String ?? "Order #\(orderId)"
        let title1  = info["title1"]  as? String ?? ""
        let progress = info["progress"] as? Int ?? 0
        let isPickup = info["isPickup"] as? Bool ?? false

        // If activity for this order already exists → update instead
        if activeActivities[orderId] != nil {
            print("[LiveActivityManager] Activity for order \(orderId) already exists — updating instead")
            updateLiveActivity(data: data, result: result)
            return
        }

        let lang = savedLang
        let attributes = LiveActivityWidgetAttributes(orderId: orderId)
        let state = LiveActivityWidgetAttributes.ContentState(
            title: title,
            title1: title1,
            progress: progress,
            isPickup: isPickup,
            lang: lang
        )

        print("[LiveActivityManager] Creating activity for order \(orderId) | progress=\(progress) isPickup=\(isPickup) lang=\(lang)")

        Task {
            do {
                let activity = try Activity<LiveActivityWidgetAttributes>.request(
                    attributes: attributes,
                    content: .init(state: state, staleDate: nil),
                    pushType: nil  // Set to .token when push entitlements are configured
                )
                self.activeActivities[orderId] = activity
                self.currentStates[orderId] = state

                print("[LiveActivityManager] ✅ Live Activity started for order \(orderId) | id: \(activity.id)")

                // Observe push token updates and send to Flutter
                self.observePushToken(for: activity, orderId: orderId)

                result(true)
            } catch {
                let msg = "Failed to start live activity: \(error.localizedDescription)"
                print("[LiveActivityManager] ❌ \(msg)")
                result(FlutterError(code: "START_FAILED", message: msg, details: "\(error)"))
            }
        }
    }

    // MARK: - Update Live Activity

    func updateLiveActivity(data: [String: Any]?, result: @escaping FlutterResult) {
        print("[LiveActivityManager] updateLiveActivity called with data: \(String(describing: data))")

        guard let info = data else {
            let msg = "No data provided to updateLiveActivity"
            print("[LiveActivityManager] ERROR: \(msg)")
            result(FlutterError(code: "INVALID_DATA", message: msg, details: nil))
            return
        }

        let orderId = info["orderId"] as? Int ?? 0

        guard let activity = activeActivities[orderId] else {
            let msg = "No active live activity found for order \(orderId)"
            print("[LiveActivityManager] ERROR: \(msg)")
            result(FlutterError(code: "NO_ACTIVITY", message: msg, details: nil))
            return
        }

        // Merge with existing state (partial update — like Android's nullable fields)
        let existing = currentStates[orderId]
        let lang = savedLang

        let updatedState = LiveActivityWidgetAttributes.ContentState(
            title:    info["title"]    as? String ?? existing?.title    ?? "Order #\(orderId)",
            title1:   info["title1"]   as? String ?? existing?.title1   ?? "",
            progress: info["progress"] as? Int    ?? existing?.progress ?? 0,
            isPickup: info["isPickup"] as? Bool   ?? existing?.isPickup ?? false,
            lang:     lang
        )

        currentStates[orderId] = updatedState

        print("[LiveActivityManager] Updating order \(orderId) | progress=\(updatedState.progress) isPickup=\(updatedState.isPickup)")

        Task {
            let content = ActivityContent(state: updatedState, staleDate: nil)
            await activity.update(content)
            print("[LiveActivityManager] ✅ Live Activity updated for order \(orderId)")
            result(true)
        }
    }

    // MARK: - End Live Activity

    func endLiveActivity(data: [String: Any]?, result: @escaping FlutterResult) {
        print("[LiveActivityManager] endLiveActivity called with data: \(String(describing: data))")

        let orderId = data?["orderId"] as? Int ?? 0

        guard let activity = activeActivities[orderId] else {
            let msg = "No active live activity found for order \(orderId)"
            print("[LiveActivityManager] WARNING: \(msg) — ignoring gracefully")
            result(true) // Don't crash — just succeed silently
            return
        }

        print("[LiveActivityManager] Ending activity for order \(orderId)")

        Task {
            // Show final "delivered" state before dismissing
            if let state = currentStates[orderId] {
                let deliveredState = LiveActivityWidgetAttributes.ContentState(
                    title: state.title,
                    title1: state.title1,
                    progress: 100,
                    isPickup: state.isPickup,
                    lang: state.lang
                )
                let content = ActivityContent(state: deliveredState, staleDate: nil)
                await activity.update(content)
            }

            // Auto-dismiss after 5 seconds (matching Android's 6-second delay)
            try? await Task.sleep(nanoseconds: 5_000_000_000)

            await activity.end(dismissalPolicy: .immediate)
            self.activeActivities.removeValue(forKey: orderId)
            self.currentStates.removeValue(forKey: orderId)

            print("[LiveActivityManager] ✅ Live Activity ended for order \(orderId)")
            result(true)
        }
    }

    // MARK: - End All Activities

    func endAllActivities() {
        print("[LiveActivityManager] Ending all active activities")
        Task {
            for activity in Activity<LiveActivityWidgetAttributes>.activities {
                await activity.end(dismissalPolicy: .immediate)
            }
            activeActivities.removeAll()
            currentStates.removeAll()
            print("[LiveActivityManager] ✅ All activities ended")
        }
    }

    // MARK: - Firebase Push Notification Handling

    /// Called from AppDelegate when a push notification of type "order" arrives
    func handleOrderPushNotification(data: [String: Any]) {
        print("[LiveActivityManager] handleOrderPushNotification: \(data)")

        guard let jsonString = data["data"] as? String,
              let jsonData = jsonString.data(using: .utf8),
              let obj = try? JSONSerialization.jsonObject(with: jsonData) as? [String: Any] else {
            print("[LiveActivityManager] ERROR: Could not parse push notification data")
            return
        }

        guard let id = obj["id"] as? Int else {
            print("[LiveActivityManager] ERROR: No 'id' in push data")
            return
        }

        guard let statusString = (obj["status"] as? String)?.lowercased(),
              let status = OrderStatus(rawValue: statusString) else {
            print("[LiveActivityManager] ERROR: Unknown or missing 'status' in push data")
            return
        }

        // Skip pendingfromcustomercare (matches Android behavior)
        if status == .pendingfromcustomercare {
            print("[LiveActivityManager] Ignoring pendingfromcustomercare")
            return
        }

        let progress = status.progress

        if status == .delivered {
            // Update to delivered, then auto-end after delay
            if activeActivities[id] != nil {
                let updateData: [String: Any] = ["orderId": id, "progress": progress]
                updateLiveActivity(data: updateData) { _ in }

                DispatchQueue.main.asyncAfter(deadline: .now() + 6.0) {
                    self.endLiveActivity(data: ["orderId": id]) { _ in }
                }
            }
        } else {
            // Start or update
            var activityData: [String: Any] = ["orderId": id, "progress": progress]

            // If the status implies pickup, set isPickup
            if status.isPickupStatus {
                activityData["isPickup"] = true
            }

            if activeActivities[id] != nil {
                updateLiveActivity(data: activityData) { _ in }
            } else {
                // Start new activity from push — use defaults for title
                activityData["title"] = "Order #\(id)"
                activityData["title1"] = ""
                startLiveActivity(data: activityData) { _ in }
            }
        }
    }

    // MARK: - Push Token Observation

    /// Observes ActivityKit push token updates and sends them to Flutter
    private func observePushToken(for activity: Activity<LiveActivityWidgetAttributes>, orderId: Int) {
        Task {
            for await tokenData in activity.pushTokenUpdates {
                let tokenString = tokenData.map { String(format: "%02x", $0) }.joined()
                print("[LiveActivityManager] 🔑 Push token for order \(orderId): \(tokenString)")

                // Send to Flutter so the backend can use it for push-to-update
                DispatchQueue.main.async {
                    self.flutterChannel?.invokeMethod("onPushTokenUpdate", arguments: [
                        "orderId": orderId,
                        "pushToken": tokenString,
                    ])
                }
            }
        }
    }

    // MARK: - Restore Activities After App Restart

    /// Call on app launch to restore references to any still-running activities
    func restoreActivities() {
        Task {
            for activity in Activity<LiveActivityWidgetAttributes>.activities {
                let orderId = activity.attributes.orderId
                activeActivities[orderId] = activity
                currentStates[orderId] = activity.content.state
                print("[LiveActivityManager] 🔄 Restored activity for order \(orderId)")

                // Re-observe push tokens
                observePushToken(for: activity, orderId: orderId)
            }
            print("[LiveActivityManager] Restored \(activeActivities.count) activities")
        }
    }
}
