import SwiftUI
#if os(iOS)
import StoreKit
#endif

/// Style 25: Reviewer Hall of Fame & Founding Backer Popup.
/// Uses social prestige and legacy to motivate 5-star reviews.
public struct HallOfFamePopup: View {
    public var config: RatingPopupConfiguration
    public var onRate: (Double) -> Void
    public var onDismiss: () -> Void

    @State private var showConfetti: Bool = true
    @State private var trophyScale: CGFloat = 0.8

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
        ZStack {
            VStack(spacing: 20) {
                // Trophy Graphic
                ZStack {
                    Circle()
                        .fill(
                            LinearGradient(colors: [Color.yellow.opacity(0.35), Color.orange.opacity(0.2)], startPoint: .topLeading, endPoint: .bottomTrailing)
                        )
                        .frame(width: 86, height: 86)
                        .scaleEffect(trophyScale)

                    Image(systemName: "trophy.fill")
                        .font(.system(size: 44))
                        .foregroundStyle(LinearGradient(colors: [.yellow, .orange], startPoint: .top, endPoint: .bottom))
                        .shadow(color: Color.yellow.opacity(0.6), radius: 10)
                        .scaleEffect(trophyScale)
                }
                .padding(.top, 4)

                VStack(spacing: 6) {
                    Text("Join Our Hall of Fame 🏆")
                        .font(.system(size: 21, weight: .heavy, design: .rounded))
                        .multilineTextAlignment(.center)

                    Text("Leave a 5-star review on the App Store to be featured on our in-app Founding Supporters Wall & release credits!")
                        .font(.system(size: 13))
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 6)
                }

                // Hall of Fame Perks List
                VStack(spacing: 6) {
                    HStack(spacing: 8) {
                        Image(systemName: "checkmark.circle.fill")
                            .foregroundColor(.green)
                            .font(.system(size: 14))
                        Text("Permanent Founding Supporter Credit")
                            .font(.system(size: 12, weight: .medium))
                        Spacer()
                    }
                    HStack(spacing: 8) {
                        Image(systemName: "checkmark.circle.fill")
                            .foregroundColor(.green)
                            .font(.system(size: 14))
                        Text("Direct input on upcoming roadmap features")
                            .font(.system(size: 12, weight: .medium))
                        Spacer()
                    }
                }
                .padding(12)
                .background(Color.popupSecondaryBackground)
                .cornerRadius(12)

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
                            Text("⭐️ Claim Hall of Fame Spot")
                        }
                        .font(.system(size: 15, weight: .bold))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 14)
                        .background(
                            LinearGradient(colors: [.yellow, .orange, .pink], startPoint: .leading, endPoint: .trailing)
                        )
                        .cornerRadius(16)
                        .shadow(color: Color.orange.opacity(0.4), radius: 10, y: 5)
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
                    .shadow(color: Color.yellow.opacity(0.18), radius: 26, x: 0, y: 12)
            )

            if showConfetti {
                ConfettiView(count: 50)
            }
        }
        .onAppear {
            withAnimation(.spring(response: 0.5, dampingFraction: 0.55)) {
                trophyScale = 1.0
            }
        }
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

#Preview { HallOfFamePopup(config: .init()) { _ in } onDismiss: { } }
