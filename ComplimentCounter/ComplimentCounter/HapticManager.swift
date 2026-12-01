import UIKit

enum HapticStyle {
    case tap, success, warning
}

struct HapticManager {
    static func play(_ style: HapticStyle) {
        switch style {
        case .tap:
            let g = UIImpactFeedbackGenerator(style: .medium)
            g.impactOccurred()
        case .success:
            let g = UINotificationFeedbackGenerator()
            g.notificationOccurred(.success)
        case .warning:
            let g = UINotificationFeedbackGenerator()
            g.notificationOccurred(.warning)
        }
    }
}
