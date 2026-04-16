//
//  LiveActivityManager.swift
//  Runner
//
//  Created by يزن الشيخ on 21/03/2026.
//

import Foundation
import ActivityKit
import Flutter

@available(iOS 16.2, *)
class LiveActivityManager {
    static let shared = LiveActivityManager()
    private var liveActivity: Activity<LiveActivityWidgetAttributes>? = nil
    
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
        
        let attributes = LiveActivityWidgetAttributes()
        let state = LiveActivityWidgetAttributes.ContentState(
            driverCode: info["driverCode"] as? String ?? "",
            carModel: info["carModel"] as? String ?? "",
            minutesToArrive: info["minutesToArrive"] as? Int ?? 0,
            carArriveProgress: info["carArriveProgress"] as? Int ?? 0
        )
        
        print("[LiveActivityManager] Creating activity with state: driverCode=\(state.driverCode), carModel=\(state.carModel), minutesToArrive=\(state.minutesToArrive), carArriveProgress=\(state.carArriveProgress)")
        
        Task {
            do {
                let activity = try Activity<LiveActivityWidgetAttributes>.request(
                    attributes: attributes,
                    content: .init(state: state, staleDate: nil),
                    pushType: nil
                )
                self.liveActivity = activity
                print("[LiveActivityManager] ✅ Live Activity started successfully with id: \(activity.id)")
                result(true)
            } catch {
                let msg = "Failed to start live activity: \(error.localizedDescription)"
                print("[LiveActivityManager] ❌ \(msg)")
                result(FlutterError(code: "START_FAILED", message: msg, details: "\(error)"))
            }
        }
    }
    
    func updateLiveActivity(data: [String: Any]?, result: @escaping FlutterResult) {
        print("[LiveActivityManager] updateLiveActivity called with data: \(String(describing: data))")
        
        guard let activity = liveActivity else {
            let msg = "No active live activity to update. Did you start one first?"
            print("[LiveActivityManager] ERROR: \(msg)")
            result(FlutterError(code: "NO_ACTIVITY", message: msg, details: nil))
            return
        }
        
        guard let info = data else {
            let msg = "No data provided to updateLiveActivity"
            print("[LiveActivityManager] ERROR: \(msg)")
            result(FlutterError(code: "INVALID_DATA", message: msg, details: nil))
            return
        }
        
        let updatedState = LiveActivityWidgetAttributes.ContentState(
            driverCode: info["driverCode"] as? String ?? "",
            carModel: info["carModel"] as? String ?? "",
            minutesToArrive: info["minutesToArrive"] as? Int ?? 0,
            carArriveProgress: info["carArriveProgress"] as? Int ?? 0
        )
        
        print("[LiveActivityManager] Updating activity \(activity.id) with state: minutesToArrive=\(updatedState.minutesToArrive), carArriveProgress=\(updatedState.carArriveProgress)")
        
        Task {
                let content = ActivityContent(state: updatedState, staleDate: nil)
                await activity.update(content)
                print("[LiveActivityManager] ✅ Live Activity updated successfully")
                result(true)
        }
    }
    
    func endLiveActivity(result: @escaping FlutterResult) {
        print("[LiveActivityManager] endLiveActivity called")
        
        guard let activity = liveActivity else {
            let msg = "No active live activity to end"
            print("[LiveActivityManager] ERROR: \(msg)")
            result(FlutterError(code: "NO_ACTIVITY", message: msg, details: nil))
            return
        }
        
        print("[LiveActivityManager] Ending activity: \(activity.id)")
        
        Task {
            await activity.end(dismissalPolicy: .immediate)
            self.liveActivity = nil
            print("[LiveActivityManager] ✅ Live Activity ended successfully")
            result(true)
        }
    }
}
