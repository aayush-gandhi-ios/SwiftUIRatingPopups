import SwiftUI
#if os(iOS)
import StoreKit
#endif

/// Style 23: Habit Streak Flame Celebration Popup.
/// Leverages the psychology of Loss Aversion and Pride when a user reaches a streak milestone.
public struct StreakFlamePopup: View {
    public var config: RatingPopupConfiguration
    public var onRate: (Double) -> Void
    public var onDismiss: () -> Void

    @State private var flameScale: CGFloat = 0.8
    @State private var showConfetti: Bool = true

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
                // Pulsing Flame Icon
                ZStack {
                    Circle()
                        .fill(
                            LinearGradient(
                                colors: [Color.orange.opacity(0.35), Color.red.opacity(0.2)],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .frame(width: 86, height: 86)
                        .scaleEffect(flameScale)

                    Image(systemName: "flame.fill")
                        .font(.system(size: 46))
                        .foregroundStyle(
                            LinearGradient(colors: [.yellow, .orange, .red], startPoint: .top, endPoint: .bottom)
                        )
                        .shadow(color: Color.orange.opacity(0.7), radius: 12)
                        .scaleEffect(flameScale)
                }
                .padding(.top, 4)

                // Streak Badge & Title
                VStack(spacing: 6) {
                    Text("\(config.streakDaysCount)-Day Streak Active! 🔥")
                        .font(.system(size: 22, weight: .heavy, design: .rounded))
                        .multilineTextAlignment(.center)

                    Text("You're on fire! Keeping a streak is hard, but you're crushing it. Would you celebrate this milestone with a 5-star review on the App Store?")
                        .font(.system(size: 13))
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 6)
                }

                // 5 Glowing Stars
                HStack(spacing: 12) {
                    ForEach(1...5, id: \.self) { star in
                        Image(systemName: "star.fill")
                            .font(.system(size: 28))
                            .foregroundColor(.yellow)
                            .shadow(color: Color.orange.opacity(0.5), radius: 6)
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
                            Image(systemName: "flame.fill")
                            Text("🔥 Celebrate with 5 Stars")
                        }
                        .font(.system(size: 16, weight: .bold))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 14)
                        .background(
                            LinearGradient(colors: [Color.orange, Color.red, Color.pink], startPoint: .leading, endPoint: .trailing)
                        )
                        .cornerRadius(16)
                        .shadow(color: Color.orange.opacity(0.4), radius: 10, y: 5)
                    }

                    Button("Keep Going") {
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
                    .shadow(color: Color.orange.opacity(0.2), radius: 26, x: 0, y: 12)
            )

            if showConfetti {
                ConfettiView(count: 50)
            }
        }
        .onAppear {
            withAnimation(.spring(response: 0.5, dampingFraction: 0.5).repeatForever(autoreverses: true)) {
                flameScale = 1.08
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
