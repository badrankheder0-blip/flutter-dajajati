import ActivityKit
import WidgetKit
import SwiftUI

// MARK: - Activity Attributes (shared between main app & widget)

struct LiveActivityWidgetAttributes: ActivityAttributes {
    /// Static data — set once when the activity is created
    public var orderId: Int

    public struct ContentState: Codable, Hashable {
        var title: String       // e.g. "Order #123"
        var title1: String      // e.g. "Dajajati"
        var progress: Int       // 0–100
        var isPickup: Bool
        var lang: String        // "en" or "ar" — used for localization inside the widget
    }
}

// MARK: - Widget Configuration

struct LiveActivityWidgetLiveActivity: Widget {
    var body: some WidgetConfiguration {
        ActivityConfiguration(for: LiveActivityWidgetAttributes.self) { context in
            // Lock Screen / Notification Banner — switch at delivered state
            if context.state.progress >= 100 {
                OrderDeliveredView(context: context)
                    .activityBackgroundTint(Color.black.opacity(0.85))
                    .widgetURL(URL(string: "dajajati://order?id=\(context.attributes.orderId)"))
            } else {
                OrderTrackingBannerView(context: context)
                    .activityBackgroundTint(Color.black.opacity(0.85))
                    .widgetURL(URL(string: "dajajati://order?id=\(context.attributes.orderId)"))
            }
        } dynamicIsland: { context in
            DynamicIsland {
                // MARK: Expanded Regions
                DynamicIslandExpandedRegion(.leading) {
                    VStack(alignment: .leading, spacing: 2) {
                        Text(context.state.title)
                            .font(.system(size: 14, weight: .semibold))
                            .foregroundColor(.white)
                        Text(context.state.title1)
                            .font(.system(size: 11))
                            .foregroundColor(.gray)
                    }
                    .padding(.leading, 4)
                }

                DynamicIslandExpandedRegion(.trailing) {
                    Text(OrderStrings.stepText(
                        for: context.state.progress,
                        isPickup: context.state.isPickup,
                        lang: context.state.lang
                    ))
                        .font(.system(size: 13, weight: .medium))
                        .foregroundColor(OrderColors.active)
                        .padding(.trailing, 4)
                }

                DynamicIslandExpandedRegion(.bottom) {
                    if context.state.progress >= 100 {
                        // Delivered — show celebration
                        HStack(spacing: 6) {
                            Image(systemName: "checkmark.seal.fill")
                                .font(.system(size: 20))
                                .foregroundColor(.green)
                            Text(OrderStrings.stepText(
                                for: context.state.progress,
                                isPickup: context.state.isPickup,
                                lang: context.state.lang
                            ))
                                .font(.system(size: 14, weight: .semibold))
                                .foregroundColor(.green)
                        }
                        .padding(.bottom, 4)
                    } else {
                        StepIndicatorView(
                            currentStep: OrderStepHelper.step(for: context.state.progress),
                            isPickup: context.state.isPickup
                        )
                        .padding(.horizontal, 8)
                        .padding(.bottom, 4)
                    }
                }
            } compactLeading: {
                // Compact: leading icon
                OrderIcons.stepIcon(
                    for: OrderStepHelper.step(for: context.state.progress),
                    isPickup: context.state.isPickup
                )
                    .font(.system(size: 14))
                    .foregroundColor(OrderColors.active)
            } compactTrailing: {
                // Compact: step text
                Text(OrderStrings.stepText(
                    for: context.state.progress,
                    isPickup: context.state.isPickup,
                    lang: context.state.lang
                ))
                    .font(.system(size: 12, weight: .medium))
                    .foregroundColor(.white)
                    .lineLimit(1)
                    .minimumScaleFactor(0.7)
            } minimal: {
                // Minimal: single icon
                OrderIcons.stepIcon(
                    for: OrderStepHelper.step(for: context.state.progress),
                    isPickup: context.state.isPickup
                )
                    .font(.system(size: 14))
                    .foregroundColor(OrderColors.active)
            }
            .widgetURL(URL(string: "dajajati://order?id=\(context.attributes.orderId)"))
        }
    }
}

// MARK: - Lock Screen Banner View

struct OrderTrackingBannerView: View {
    let context: ActivityViewContext<LiveActivityWidgetAttributes>

    private var step: Int {
        OrderStepHelper.step(for: context.state.progress)
    }

    private var stepText: String {
        OrderStrings.stepText(
            for: context.state.progress,
            isPickup: context.state.isPickup,
            lang: context.state.lang
        )
    }

    private var isRTL: Bool {
        context.state.lang == "ar"
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            // Title row
            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 2) {
                    Text(context.state.title)
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(.white)
                    Text(context.state.title1)
                        .font(.system(size: 13))
                        .foregroundColor(.gray)
                }

                Spacer()

                // Step text badge
                Text(stepText)
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundColor(.white)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(
                        Capsule().fill(OrderColors.active.opacity(0.85))
                    )
            }

            // 4-step progress indicator
            StepIndicatorView(
                currentStep: step,
                isPickup: context.state.isPickup
            )
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 14)
        .background(Color(hex: "#0F0F10"))
        .environment(\.layoutDirection, isRTL ? .rightToLeft : .leftToRight)
    }
}

// MARK: - Delivered View (shown when progress >= 100)

struct OrderDeliveredView: View {
    let context: ActivityViewContext<LiveActivityWidgetAttributes>

    private var isRTL: Bool {
        context.state.lang == "ar"
    }

    private var deliveredText: String {
        OrderStrings.localizedString("order_delivered", lang: context.state.lang)
    }

    var body: some View {
        VStack(spacing: 12) {
            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 2) {
                    Text(context.state.title)
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(.white)
                    Text(context.state.title1)
                        .font(.system(size: 13))
                        .foregroundColor(.gray)
                }

                Spacer()

                // Checkmark badge
                ZStack {
                    Circle()
                        .fill(Color.green)
                        .frame(width: 36, height: 36)
                    Image(systemName: "checkmark")
                        .font(.system(size: 16, weight: .bold))
                        .foregroundColor(.white)
                }
            }

            // Delivered text
            Text(deliveredText)
                .font(.system(size: 15, weight: .semibold))
                .foregroundColor(.green)
                .frame(maxWidth: .infinity, alignment: .center)

            // All 4 steps completed
            StepIndicatorView(
                currentStep: 4,
                isPickup: context.state.isPickup
            )
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 14)
        .background(Color(hex: "#0F0F10"))
        .environment(\.layoutDirection, isRTL ? .rightToLeft : .leftToRight)
    }
}

// MARK: - 4-Step Progress Indicator

struct StepIndicatorView: View {
    let currentStep: Int
    let isPickup: Bool

    var body: some View {
        HStack(spacing: 0) {
            // Step 1 — Pending
            StepCircle(
                icon: OrderIcons.pendingIcon(),
                isActive: currentStep >= 1
            )

            StepDividerLine(isActive: currentStep >= 2)

            // Step 2 — Approved
            StepCircle(
                icon: OrderIcons.approvedIcon(),
                isActive: currentStep >= 2
            )

            StepDividerLine(isActive: currentStep >= 3)

            // Step 3 — Delivery or Pickup
            StepCircle(
                icon: isPickup ? OrderIcons.pickupIcon() : OrderIcons.deliveryIcon(),
                isActive: currentStep >= 3
            )

            StepDividerLine(isActive: currentStep >= 4)

            // Step 4 — Delivered
            StepCircle(
                icon: OrderIcons.deliveredIcon(),
                isActive: currentStep >= 4
            )
        }
    }
}

// MARK: - Step Circle

struct StepCircle: View {
    let icon: Image
    let isActive: Bool

    var body: some View {
        ZStack {
            Circle()
                .fill(isActive ? OrderColors.active : OrderColors.inactiveBg)
                .frame(width: 30, height: 30)
            icon
                .font(.system(size: 13, weight: .medium))
                .foregroundColor(isActive ? .white : OrderColors.inactive)
        }
    }
}

// MARK: - Step Divider Line

struct StepDividerLine: View {
    let isActive: Bool

    var body: some View {
        Rectangle()
            .fill(isActive ? OrderColors.active : OrderColors.inactive.opacity(0.3))
            .frame(height: 3)
    }
}

// MARK: - Icons
// ⚠️ To use custom icons:
//   1. Add your icon assets to LiveActivityWidget/Assets.xcassets
//   2. Replace `Image(systemName: ...)` with `Image("your_asset_name")`
//   Example: static func pendingIcon() -> Image { Image("ic_pending") }

struct OrderIcons {
    static func pendingIcon() -> Image {
        Image(systemName: "clock.fill")
    }

    static func approvedIcon() -> Image {
        Image(systemName: "checkmark.circle.fill")
    }

    static func deliveryIcon() -> Image {
        Image(systemName: "car.fill")
    }

    static func pickupIcon() -> Image {
        Image(systemName: "bag.fill")
    }

    static func deliveredIcon() -> Image {
        Image(systemName: "flag.fill")
    }

    /// Returns the appropriate icon for a given step
    static func stepIcon(for step: Int, isPickup: Bool) -> Image {
        switch step {
        case 1:  return pendingIcon()
        case 2:  return approvedIcon()
        case 3:  return isPickup ? pickupIcon() : deliveryIcon()
        case 4:  return deliveredIcon()
        default: return pendingIcon()
        }
    }
}

// MARK: - Colors (matching Android #FF6347)

struct OrderColors {
    static let active = Color(red: 1.0, green: 0.388, blue: 0.278)    // #FF6347 — tomato
    static let inactive = Color.gray
    static let inactiveBg = Color.gray.opacity(0.25)
}

// MARK: - Step Helper

struct OrderStepHelper {
    /// Maps progress (0–100) to step (1–4), matching Android logic
    static func step(for progress: Int) -> Int {
        if progress <= 25 { return 1 }
        if progress <= 50 { return 2 }
        if progress <= 75 { return 3 }
        return 4
    }
}

// MARK: - Localization
// Uses .strings files when available, falls back to hardcoded dictionaries.
// The `lang` parameter comes from ContentState (set by LiveActivityManager from UserDefaults).

struct OrderStrings {
    /// Returns the localized step text for the given progress, pickup mode, and language
    static func stepText(for progress: Int, isPickup: Bool, lang: String) -> String {
        let step = OrderStepHelper.step(for: progress)
        let key: String

        switch step {
        case 1:  key = "order_pending"
        case 2:  key = "order_approved"
        case 3:  key = isPickup ? "ready_to_pickup" : "out_for_delivery"
        case 4:  key = "order_delivered"
        default: key = "order_pending"
        }

        return localizedString(key, lang: lang)
    }

    /// Loads a localized string from the widget's .strings bundle, with a hardcoded fallback
    static func localizedString(_ key: String, lang: String) -> String {
        // Try loading from .lproj bundle
        if let path = Bundle.main.path(forResource: lang, ofType: "lproj"),
           let bundle = Bundle(path: path) {
            let result = NSLocalizedString(key, bundle: bundle, comment: "")
            if result != key { return result }
        }

        // Fallback to hardcoded dictionaries
        return fallbackString(key, lang: lang)
    }

    private static func fallbackString(_ key: String, lang: String) -> String {
        let strings: [String: [String: String]] = [
            "en": [
                "order_pending":     "Pending",
                "order_approved":    "Approved",
                "out_for_delivery":  "Out for Delivery",
                "ready_to_pickup":   "Ready for Pickup",
                "order_delivered":   "Delivered",
            ],
            "ar": [
                "order_pending":     "قيد الانتظار",
                "order_approved":    "تمت الموافقة",
                "out_for_delivery":  "في الطريق إليك",
                "ready_to_pickup":   "جاهز للاستلام",
                "order_delivered":   "تم التوصيل",
            ],
        ]
        return strings[lang]?[key] ?? strings["en"]?[key] ?? key
    }
}

// MARK: - Xcode Previews

extension LiveActivityWidgetAttributes {
    fileprivate static var preview: LiveActivityWidgetAttributes {
        LiveActivityWidgetAttributes(orderId: 1234)
    }
}

extension LiveActivityWidgetAttributes.ContentState {
    // English — Delivery
    fileprivate static var step1: LiveActivityWidgetAttributes.ContentState {
        .init(title: "Order #1234", title1: "Dajajati", progress: 10, isPickup: false, lang: "en")
    }

    fileprivate static var step2: LiveActivityWidgetAttributes.ContentState {
        .init(title: "Order #1234", title1: "Dajajati", progress: 40, isPickup: false, lang: "en")
    }

    fileprivate static var step3Delivery: LiveActivityWidgetAttributes.ContentState {
        .init(title: "Order #1234", title1: "Dajajati", progress: 60, isPickup: false, lang: "en")
    }

    fileprivate static var step4Delivered: LiveActivityWidgetAttributes.ContentState {
        .init(title: "Order #1234", title1: "Dajajati", progress: 100, isPickup: false, lang: "en")
    }

    // English — Pickup
    fileprivate static var step3Pickup: LiveActivityWidgetAttributes.ContentState {
        .init(title: "Order #5678", title1: "Dajajati", progress: 60, isPickup: true, lang: "en")
    }

    fileprivate static var step4PickupDelivered: LiveActivityWidgetAttributes.ContentState {
        .init(title: "Order #5678", title1: "Dajajati", progress: 100, isPickup: true, lang: "en")
    }

    // Arabic — Delivery
    fileprivate static var step1Arabic: LiveActivityWidgetAttributes.ContentState {
        .init(title: "طلب #1234", title1: "دجاجاتي", progress: 10, isPickup: false, lang: "ar")
    }

    fileprivate static var step2Arabic: LiveActivityWidgetAttributes.ContentState {
        .init(title: "طلب #1234", title1: "دجاجاتي", progress: 40, isPickup: false, lang: "ar")
    }

    fileprivate static var step3ArabicDelivery: LiveActivityWidgetAttributes.ContentState {
        .init(title: "طلب #1234", title1: "دجاجاتي", progress: 60, isPickup: false, lang: "ar")
    }

    fileprivate static var step3ArabicPickup: LiveActivityWidgetAttributes.ContentState {
        .init(title: "طلب #5678", title1: "دجاجاتي", progress: 60, isPickup: true, lang: "ar")
    }

    fileprivate static var step4Arabic: LiveActivityWidgetAttributes.ContentState {
        .init(title: "طلب #1234", title1: "دجاجاتي", progress: 100, isPickup: false, lang: "ar")
    }
}

// MARK: - Lock Screen Banner Previews

// MARK: - Preview Helper (doesn't require ActivityViewContext)

private struct PreviewBanner: View {
    let title: String
    let title1: String
    let progress: Int
    let isPickup: Bool
    let lang: String

    private var step: Int { OrderStepHelper.step(for: progress) }
    private var stepText: String { OrderStrings.stepText(for: progress, isPickup: isPickup, lang: lang) }
    private var isRTL: Bool { lang == "ar" }
    private var isDelivered: Bool { progress >= 100 }

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 2) {
                    Text(title)
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(.white)
                    Text(title1)
                        .font(.system(size: 13))
                        .foregroundColor(.gray)
                }
                Spacer()
                if isDelivered {
                    ZStack {
                        Circle().fill(Color.green).frame(width: 36, height: 36)
                        Image(systemName: "checkmark")
                            .font(.system(size: 16, weight: .bold))
                            .foregroundColor(.white)
                    }
                } else {
                    Text(stepText)
                        .font(.system(size: 12, weight: .semibold))
                        .foregroundColor(.white)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 4)
                        .background(Capsule().fill(OrderColors.active.opacity(0.85)))
                }
            }

            if isDelivered {
                Text(stepText)
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundColor(.green)
                    .frame(maxWidth: .infinity, alignment: .center)
            }

            StepIndicatorView(currentStep: step, isPickup: isPickup)
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 14)
        .background(Color(hex: "#0F0F10"))
        .environment(\.layoutDirection, isRTL ? .rightToLeft : .leftToRight)
    }
}

// MARK: - English Previews

#Preview("Step 1 — Pending (EN)") {
    PreviewBanner(title: "Order #1234", title1: "Dajajati", progress: 10, isPickup: false, lang: "en")
}

#Preview("Step 2 — Approved (EN)") {
    PreviewBanner(title: "Order #1234", title1: "Dajajati", progress: 40, isPickup: true, lang: "en")
}

#Preview("Step 3 — Out for Delivery (EN)") {
    PreviewBanner(title: "Order #1234", title1: "Dajajati", progress: 60, isPickup: false, lang: "en")
}

#Preview("Step 3 — Ready for Pickup (EN)") {
    PreviewBanner(title: "Order #5678", title1: "Dajajati", progress: 60, isPickup: true, lang: "en")
}

#Preview("Step 4 — Delivered (EN)") {
    PreviewBanner(title: "Order #1234", title1: "Dajajati", progress: 100, isPickup: false, lang: "en")
}

#Preview("Step 4 — Pickup Delivered (EN)") {
    PreviewBanner(title: "Order #5678", title1: "Dajajati", progress: 100, isPickup: true, lang: "en")
}

// MARK: - Arabic Previews

#Preview("Step 1 — قيد الانتظار (AR)") {
    PreviewBanner(title: "طلب #1234", title1: "دجاجاتي", progress: 10, isPickup: false, lang: "ar")
}

#Preview("Step 2 — تمت الموافقة (AR)") {
    PreviewBanner(title: "طلب #1234", title1: "دجاجاتي", progress: 40, isPickup: false, lang: "ar")
}

#Preview("Step 3 — في الطريق إليك (AR)") {
    PreviewBanner(title: "طلب #1234", title1: "دجاجاتي", progress: 60, isPickup: false, lang: "ar")
}

#Preview("Step 3 — جاهز للاستلام (AR)") {
    PreviewBanner(title: "طلب #5678", title1: "دجاجاتي", progress: 60, isPickup: true, lang: "ar")
}

#Preview("Step 4 — تم التوصيل (AR)") {
    PreviewBanner(title: "طلب #1234", title1: "دجاجاتي", progress: 100, isPickup: false, lang: "ar")
}

// MARK: - Dynamic Island Preview Helpers

/// Simulates the Dynamic Island expanded view
private struct PreviewDynamicIslandExpanded: View {
    let title: String
    let title1: String
    let progress: Int
    let isPickup: Bool
    let lang: String

    private var step: Int { OrderStepHelper.step(for: progress) }
    private var stepText: String { OrderStrings.stepText(for: progress, isPickup: isPickup, lang: lang) }
    private var isDelivered: Bool { progress >= 100 }

    var body: some View {
        VStack(spacing: 0) {
            // Expanded Dynamic Island shape
            VStack(spacing: 8) {
                // Leading + Trailing row
                HStack(alignment: .top) {
                    VStack(alignment: .leading, spacing: 2) {
                        Text(title)
                            .font(.system(size: 14, weight: .semibold))
                            .foregroundColor(.white)
                        Text(title1)
                            .font(.system(size: 11))
                            .foregroundColor(.gray)
                    }
                    Spacer()
                    Text(stepText)
                        .font(.system(size: 13, weight: .medium))
                        .foregroundColor(OrderColors.active)
                }

                // Bottom region
                if isDelivered {
                    HStack(spacing: 6) {
                        Image(systemName: "checkmark.seal.fill")
                            .font(.system(size: 20))
                            .foregroundColor(.green)
                        Text(stepText)
                            .font(.system(size: 14, weight: .semibold))
                            .foregroundColor(.green)
                    }
                } else {
                    StepIndicatorView(currentStep: step, isPickup: isPickup)
                        .padding(.horizontal, 4)
                }
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 14)
            .background(
                RoundedRectangle(cornerRadius: 36, style: .continuous)
                    .fill(Color.black)
            )
        }
        .padding(.horizontal, 12)
        .background(Color(hex: "#1C1C1E"))
    }
}

/// Simulates the Dynamic Island compact view
private struct PreviewDynamicIslandCompact: View {
    let progress: Int
    let isPickup: Bool
    let lang: String

    private var step: Int { OrderStepHelper.step(for: progress) }
    private var stepText: String { OrderStrings.stepText(for: progress, isPickup: isPickup, lang: lang) }

    var body: some View {
        HStack(spacing: 12) {
            // Leading
            OrderIcons.stepIcon(for: step, isPickup: isPickup)
                .font(.system(size: 14))
                .foregroundColor(OrderColors.active)

            Spacer()

            // Trailing
            Text(stepText)
                .font(.system(size: 12, weight: .medium))
                .foregroundColor(.white)
                .lineLimit(1)
                .minimumScaleFactor(0.7)
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 10)
        .background(
            Capsule().fill(Color.black)
        )
        .padding(.horizontal, 80)
        .background(Color(hex: "#1C1C1E"))
    }
}

/// Simulates the Dynamic Island minimal view
private struct PreviewDynamicIslandMinimal: View {
    let progress: Int
    let isPickup: Bool

    private var step: Int { OrderStepHelper.step(for: progress) }

    var body: some View {
        ZStack {
            Circle()
                .fill(Color.black)
                .frame(width: 36, height: 36)
            OrderIcons.stepIcon(for: step, isPickup: isPickup)
                .font(.system(size: 14))
                .foregroundColor(OrderColors.active)
        }
        .padding(20)
        .background(Color(hex: "#1C1C1E"))
    }
}

// MARK: - Dynamic Island Expanded Previews

#Preview("DI Expanded — Step 1 Pending") {
    PreviewDynamicIslandExpanded(title: "Order #1234", title1: "Dajajati", progress: 10, isPickup: false, lang: "en")
}

#Preview("DI Expanded — Step 2 Approved") {
    PreviewDynamicIslandExpanded(title: "Order #1234", title1: "Dajajati", progress: 40, isPickup: false, lang: "en")
}

#Preview("DI Expanded — Step 3 Delivery") {
    PreviewDynamicIslandExpanded(title: "Order #1234", title1: "Dajajati", progress: 60, isPickup: false, lang: "en")
}

#Preview("DI Expanded — Step 3 Pickup") {
    PreviewDynamicIslandExpanded(title: "Order #5678", title1: "Dajajati", progress: 60, isPickup: true, lang: "en")
}

#Preview("DI Expanded — Step 4 Delivered") {
    PreviewDynamicIslandExpanded(title: "Order #1234", title1: "Dajajati", progress: 100, isPickup: false, lang: "en")
}

// MARK: - Dynamic Island Compact Previews

#Preview("DI Compact — Step 1") {
    PreviewDynamicIslandCompact(progress: 10, isPickup: false, lang: "en")
}

#Preview("DI Compact — Step 2") {
    PreviewDynamicIslandCompact(progress: 40, isPickup: false, lang: "en")
}

#Preview("DI Compact — Step 3 Delivery") {
    PreviewDynamicIslandCompact(progress: 60, isPickup: false, lang: "en")
}

#Preview("DI Compact — Step 3 Pickup") {
    PreviewDynamicIslandCompact(progress: 60, isPickup: true, lang: "en")
}

#Preview("DI Compact — Step 4 Delivered") {
    PreviewDynamicIslandCompact(progress: 100, isPickup: false, lang: "en")
}

// MARK: - Dynamic Island Minimal Previews

#Preview("DI Minimal — Step 1") {
    PreviewDynamicIslandMinimal(progress: 10, isPickup: false)
}

#Preview("DI Minimal — Step 3 Delivery") {
    PreviewDynamicIslandMinimal(progress: 60, isPickup: false)
}

#Preview("DI Minimal — Step 3 Pickup") {
    PreviewDynamicIslandMinimal(progress: 60, isPickup: true)
}

#Preview("DI Minimal — Step 4 Delivered") {
    PreviewDynamicIslandMinimal(progress: 100, isPickup: false)
}

extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)

        let r, g, b, a: UInt64

        switch hex.count {
        case 6: // RGB (e.g. FF6347)
            (r, g, b, a) = (int >> 16, int >> 8 & 0xFF, int & 0xFF, 255)
        case 8: // ARGB (e.g. FFFF6347)
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (r, g, b, a) = (255, 255, 255, 255)
        }

        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue: Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}
