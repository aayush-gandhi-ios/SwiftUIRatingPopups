import SwiftUI

#if canImport(UIKit)
import UIKit
#elseif canImport(AppKit)
import AppKit
#endif

extension Color {
    public static var popupCardBackground: Color {
        #if os(iOS)
        return Color(uiColor: .systemBackground)
        #elseif os(macOS)
        return Color(nsColor: .windowBackgroundColor)
        #else
        return Color.white
        #endif
    }

    public static var popupSecondaryBackground: Color {
        #if os(iOS)
        return Color(uiColor: .secondarySystemBackground)
        #elseif os(macOS)
        return Color(nsColor: .controlBackgroundColor)
        #else
        return Color.gray.opacity(0.15)
        #endif
    }

    public static var popupTertiaryBackground: Color {
        #if os(iOS)
        return Color(uiColor: .tertiarySystemBackground)
        #elseif os(macOS)
        return Color(nsColor: .underPageBackgroundColor)
        #else
        return Color.gray.opacity(0.1)
        #endif
    }

    public static var popupGroupedBackground: Color {
        #if os(iOS)
        return Color(uiColor: .systemGroupedBackground)
        #elseif os(macOS)
        return Color(nsColor: .windowBackgroundColor)
        #else
        return Color.gray.opacity(0.08)
        #endif
    }

    public static var popupSecondaryGroupedBackground: Color {
        #if os(iOS)
        return Color(uiColor: .secondarySystemGroupedBackground)
        #elseif os(macOS)
        return Color(nsColor: .controlBackgroundColor)
        #else
        return Color.white
        #endif
    }

    public static var popupTertiaryGroupedBackground: Color {
        #if os(iOS)
        return Color(uiColor: .tertiarySystemGroupedBackground)
        #elseif os(macOS)
        return Color(nsColor: .underPageBackgroundColor)
        #else
        return Color.gray.opacity(0.05)
        #endif
    }

    public static var popupGray3: Color {
        #if os(iOS)
        return Color(uiColor: .systemGray3)
        #else
        return Color.gray.opacity(0.4)
        #endif
    }

    public static var popupGray4: Color {
        #if os(iOS)
        return Color(uiColor: .systemGray4)
        #else
        return Color.gray.opacity(0.3)
        #endif
    }

    public static var popupGray5: Color {
        #if os(iOS)
        return Color(uiColor: .systemGray5)
        #else
        return Color.gray.opacity(0.2)
        #endif
    }

    public static var popupPlaceholder: Color {
        #if os(iOS)
        return Color(uiColor: .placeholderText)
        #else
        return Color.secondary
        #endif
    }
}
