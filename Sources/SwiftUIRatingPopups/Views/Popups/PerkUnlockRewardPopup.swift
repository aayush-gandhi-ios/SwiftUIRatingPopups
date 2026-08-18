import SwiftUI
#if os(iOS)
import StoreKit
#endif

/// Style 20: Celebration Perk Reward Popup.
/// Rewards the user with an in-app celebratory VIP badge / theme for leaving an App Store rating.
public struct PerkUnlockRewardPopup: View {
    public var config: RatingPopupConfiguration
    public var onRate: (Double) -> Void
    public var onDismiss: () -> Void

    @State private var isUnlocked: Bool = false
    @State private var showConfetti: Bool = false
    @State private var crownScale: CGFloat = 1.0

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
                // Glowing Gold Crown
                ZStack {
                    Circle()
                        .fill(
                            LinearGradient(colors: [Color.yellow.opacity(0.35), Color.orange.opacity(0.25)], startPoint: .topLeading, endPoint: .bottomTrailing)
                        )
                        .frame(width: 82, height: 82)
                        .scaleEffect(crownScale)

                    Image(systemName: "crown.fill")
                        .font(.system(size: 42))
                        .foregroundStyle(LinearGradient(colors: [.yellow, .orange], startPoint: .top, endPoint: .bottom))
                        .shadow(color: Color.yellow.opacity(0.6), radius: 10)
                        .scaleEffect(crownScale)
                }
                .padding(.top, 4)

                VStack(spacing: 6) {
                    Text("Supporter Perk Waiting 🎁")
                        .font(.system(size: 21, weight: .heavy, design: .rounded))
                        .multilineTextAlignment(.center)

                    Text("Leave your 5-star review on the App Store and claim the exclusive \(config.rewardBadgeTitle)!")
                        .font(.system(size: 13))
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 6)
                }

                // Reward Card Preview
                HStack(spacing: 12) {
                    Image(systemName: "medal.fill")
                        .font(.system(size: 26))
                        .foregroundColor(.yellow)

                    VStack(alignment: .leading, spacing: 2) {
                        Text(config.rewardBadgeTitle)
                            .font(.system(size: 14, weight: .bold))
                        Text("Unlocks celebratory Gold VIP theme")
                            .font(.system(size: 11))
                            .foregroundColor(.secondary)
                    }

                    Spacer()

                    Image(systemName: "lock.open.fill")
                        .font(.system(size: 14))
                        .foregroundColor(.green)
                }
                .padding(12)
                .background(Color.popupSecondaryBackground)
                .cornerRadius(14)

                // Action Buttons
                VStack(spacing: 10) {
                    Button(action: {
                        if config.enableHaptics {
                            HapticsManager.notification(type: .success)
                        }
                        showConfetti = true
                        withAnimation(.spring(response: 0.3, dampingFraction: 0.5)) {
                            crownScale = 1.2
                        }
                        redirectToAppStore()
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.6) {
                            onRate(5.0)
                        }
                    }) {
                        HStack(spacing: 6) {
                            Image(systemName: "star.fill")
                            Text("Rate 5 Stars & Claim Perk 🏆")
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

                    Button("Later") {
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
                    .shadow(color: Color.yellow.opacity(0.2), radius: 26, x: 0, y: 12)
            )

            if showConfetti {
                ConfettiView(count: 60)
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
