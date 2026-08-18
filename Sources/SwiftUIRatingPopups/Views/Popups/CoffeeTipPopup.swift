import SwiftUI
#if os(iOS)
import StoreKit
#endif

/// Style 30: Virtual Coffee Tip Jar Popup.
/// Asks for a FREE 5-star review as an alternative to a paid tip or coffee.
public struct CoffeeTipPopup: View {
    public var config: RatingPopupConfiguration
    public var onRate: (Double) -> Void
    public var onDismiss: () -> Void

    @State private var steamOffset: CGFloat = 0.0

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
            // Coffee Graphic
            ZStack {
                Circle()
                    .fill(Color.brown.opacity(0.15))
                    .frame(width: 76, height: 76)

                Image(systemName: "cup.and.saucer.fill")
                    .font(.system(size: 38))
                    .foregroundStyle(
                        LinearGradient(colors: [.brown, .orange], startPoint: .top, endPoint: .bottom)
                    )
            }
            .padding(.top, 4)

            VStack(spacing: 6) {
                Text("Buy Us a Virtual Coffee? ☕️")
                    .font(.system(size: 20, weight: .bold, design: .rounded))
                    .multilineTextAlignment(.center)

                Text("Instead of paid tips, a **FREE 5-star review** on the App Store is the greatest fuel you can give our team! It takes 10 seconds and keeps updates rolling.")
                    .font(.system(size: 13))
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
                    .lineSpacing(2)
                    .padding(.horizontal, 4)
            }

            // 5 Warm Gold Stars
            HStack(spacing: 10) {
                ForEach(1...5, id: \.self) { _ in
                    Image(systemName: "star.fill")
                        .font(.system(size: 26))
                        .foregroundColor(.yellow)
                }
            }
            .padding(.vertical, 2)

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
                        Image(systemName: "cup.and.saucer.fill")
                        Text("☕️ Tip with 5 Stars (Free!)")
                    }
                    .font(.system(size: 15, weight: .bold))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14)
                    .background(
                        LinearGradient(colors: [.brown, .orange], startPoint: .leading, endPoint: .trailing)
                    )
                    .cornerRadius(16)
                    .shadow(color: Color.orange.opacity(0.35), radius: 10, y: 5)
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
                .shadow(color: Color.brown.opacity(0.18), radius: 26, x: 0, y: 12)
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
