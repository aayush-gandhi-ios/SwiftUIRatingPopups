import SwiftUI
#if os(iOS)
import StoreKit
#endif

/// Style 27: Indie vs Big Tech Shield Popup.
/// Leverages the powerful Underdog Effect & Purpose Alignment to inspire loyal 5-star support.
public struct DavidVsGoliathPopup: View {
    public var config: RatingPopupConfiguration
    public var onRate: (Double) -> Void
    public var onDismiss: () -> Void

    public init(
        config: RatingPopupConfiguration = .default,
        onRate: @escaping (Double) -> Void,
        onDismiss: @escaping () -> Void
    ) {
        self.config = config
        self.onRate = onRate
        self.onDismiss = onDismiss
    }

    public var body: some View {
        VStack(spacing: 18) {
            // Shield Graphic
            ZStack {
                Circle()
                    .fill(Color.blue.opacity(0.15))
                    .frame(width: 76, height: 76)

                Image(systemName: "shield.lefthalf.filled")
                    .font(.system(size: 38))
                    .foregroundStyle(
                        LinearGradient(colors: [.blue, .cyan], startPoint: .topLeading, endPoint: .bottomTrailing)
                    )
            }
            .padding(.top, 4)

            VStack(spacing: 6) {
                Text("Support Independent Apps 🛡️")
                    .font(.system(size: 20, weight: .bold, design: .rounded))
                    .multilineTextAlignment(.center)

                Text("Big tech companies spend millions on ads. As an indie creator, your 5-star review is the only superpower that keeps this app alive and free from bloatware.")
                    .font(.system(size: 13))
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
                    .lineSpacing(2)
                    .padding(.horizontal, 4)
            }

            // Trust Badges
            HStack(spacing: 14) {
                Label("100% Indie", systemImage: "person.fill")
                Label("No Big Tech", systemImage: "checkmark.shield.fill")
            }
            .font(.system(size: 11, weight: .semibold))
            .foregroundColor(.blue)
            .padding(.vertical, 4)

            // Action Buttons
            VStack(spacing: 10) {
                Button(action: {
                    if config.enableHaptics {
                        HapticsManager.notification(type: .success)
                    }
                    redirectToAppStore()
                    onRate(5.0)
                }) {
                    HStack(spacing: 6) {
                        Image(systemName: "star.fill")
                        Text("🛡️ Champion Us with 5 Stars")
                    }
                    .font(.system(size: 15, weight: .bold))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14)
                    .background(
                        LinearGradient(colors: [.blue, .cyan], startPoint: .leading, endPoint: .trailing)
                    )
                    .cornerRadius(16)
                    .shadow(color: Color.blue.opacity(0.35), radius: 10, y: 5)
                }

                Button("Maybe Later") {
                    onDismiss()
                }
                .font(.system(size: 13))
                .foregroundColor(.secondary)
            }
        }
        .padding(24)
        .frame(maxWidth: 350)
        .background(
            RoundedRectangle(cornerRadius: config.cornerRadius, style: .continuous)
                .fill(config.cardBackgroundColor ?? Color.popupCardBackground)
                .shadow(color: Color.blue.opacity(0.16), radius: 26, x: 0, y: 12)
        )
    }

    private func redirectToAppStore() {
        #if os(iOS)
        if let appId = config.appStoreId, let url = URL(string: "https://apps.apple.com/app/id\(appId)?action=write-review") {
            UIApplication.shared.open(url)
        } else if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene {
            SKStoreReviewController.requestReview(in: windowScene)
        }
        #endif
    }
}
