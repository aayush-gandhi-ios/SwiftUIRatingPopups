import SwiftUI

#if os(iOS)
import UIKit
#endif

/// Lightweight haptic feedback manager for rich physical sensation when rating.
public struct HapticsManager: Sendable {
    public static func selection() {
        #if os(iOS)
        let generator = UISelectionFeedbackGenerator()
        generator.prepare()
        generator.selectionChanged()
        #endif
    }

    public static func impact(style: ImpactStyle = .medium) {
        #if os(iOS)
        let feedbackStyle: UIImpactFeedbackGenerator.FeedbackStyle
        switch style {
        case .light: feedbackStyle = .light
        case .medium: feedbackStyle = .medium
        case .heavy: feedbackStyle = .heavy
        case .rigid: feedbackStyle = .rigid
        case .soft: feedbackStyle = .soft
        }
        let generator = UIImpactFeedbackGenerator(style: feedbackStyle)
        generator.prepare()
        generator.impactOccurred()
        #endif
    }

    public static func notification(type: NotificationType = .success) {
        #if os(iOS)
        let feedbackType: UINotificationFeedbackGenerator.FeedbackType
        switch type {
        case .success: feedbackType = .success
        case .warning: feedbackType = .warning
        case .error: feedbackType = .error
        }
        let generator = UINotificationFeedbackGenerator()
        generator.prepare()
        generator.notificationOccurred(feedbackType)
        #endif
    }

    public enum ImpactStyle: Sendable {
        case light, medium, heavy, rigid, soft
    }

    public enum NotificationType: Sendable {
        case success, warning, error
    }
}
