import SwiftUI
#if os(iOS)
import StoreKit
#endif

/// Style 22: Superfan VIP Power User Invitation Popup.
/// Uses psychological exclusivity & recognition to trigger high-converting 5-star reviews.
public struct SuperfanVIPPopup: View {
    public var config: RatingPopupConfiguration
    public var onRate: (Double) -> Void
    public var onDismiss: () -> Void

    @State private var showConfetti: Bool = true
    @State private var medalScale: CGFloat = 0.8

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
                // Gold Medal VIP Graphic
                ZStack {
                    Circle()
                        .fill(
                            LinearGradient(
                                colors: [Color.yellow.opacity(0.35), Color.purple.opacity(0.2)],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .frame(width: 84, height: 84)
                        .scaleEffect(medalScale)

                    Image(systemName: "medal.fill")
                        .font(.system(size: 44))
                        .foregroundStyle(LinearGradient(colors: [.yellow, .orange], startPoint: .top, endPoint: .bottom))
                        .shadow(color: Color.yellow.opacity(0.6), radius: 10)
                        .scaleEffect(medalScale)
                }
                .padding(.top, 4)

                VStack(spacing: 6) {
                    HStack(spacing: 4) {
                        Text("Top 5% Superfan")
                            .font(.system(size: 11, weight: .bold))
                            .padding(.horizontal, 8)
                            .padding(.vertical, 3)
                            .background(Color.yellow.opacity(0.2))
                            .foregroundColor(.orange)
                            .cornerRadius(8)
                    }

                    Text("You're a VIP Supporter! 🌟")
                        .font(.system(size: 21, weight: .heavy, design: .rounded))
                        .multilineTextAlignment(.center)

                    Text("You're among our most active community members. Would you leave a 5-star review on the App Store to help new users discover the app?")
                        .font(.system(size: 13))
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 6)
                }

                // VIP Star Rating Bar
                HStack(spacing: 12) {
                    ForEach(1...5, id: \.self) { star in
                        Image(systemName: "star.fill")
                            .font(.system(size: 28))
                            .foregroundColor(.yellow)
                            .shadow(color: Color.yellow.opacity(0.5), radius: 6)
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
                            Image(systemName: "star.fill")
                            Text("⭐️ Write VIP 5-Star Review")
                        }
                        .font(.system(size: 15, weight: .bold))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 14)
                        .background(
                            LinearGradient(colors: [Color.purple, Color.indigo, Color.pink], startPoint: .leading, endPoint: .trailing)
                        )
                        .cornerRadius(16)
                        .shadow(color: Color.purple.opacity(0.4), radius: 10, y: 5)
                    }

                    Button("Not Now") {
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
                    .shadow(color: Color.purple.opacity(0.18), radius: 26, x: 0, y: 12)
            )

            if showConfetti {
                ConfettiView(count: 50)
            }
        }
        .onAppear {
            withAnimation(.spring(response: 0.5, dampingFraction: 0.55)) {
                medalScale = 1.0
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
