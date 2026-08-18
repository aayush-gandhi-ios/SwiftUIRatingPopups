import SwiftUI
#if os(iOS)
import StoreKit
#endif

/// Style 26: Mystery Delight Surprise Chest Popup.
/// Uses the Variable Reward psychological principle and interactive discovery to boost 5-star ratings.
public struct MysteryChestPopup: View {
    public var config: RatingPopupConfiguration
    public var onRate: (Double) -> Void
    public var onDismiss: () -> Void

    @State private var isOpened: Bool = false
    @State private var showConfetti: Bool = false
    @State private var shakeOffset: CGFloat = 0.0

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
                // Interactive Treasure Chest / Gift Box
                ZStack {
                    Circle()
                        .fill(
                            LinearGradient(
                                colors: [isOpened ? Color.yellow.opacity(0.3) : Color.purple.opacity(0.2), Color.pink.opacity(0.2)],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .frame(width: 86, height: 86)

                    Image(systemName: isOpened ? "gift.fill" : "shippingbox.fill")
                        .font(.system(size: 42))
                        .foregroundStyle(
                            isOpened
                            ? LinearGradient(colors: [.yellow, .orange], startPoint: .top, endPoint: .bottom)
                            : LinearGradient(colors: [.purple, .indigo], startPoint: .top, endPoint: .bottom)
                        )
                        .scaleEffect(isOpened ? 1.2 : 1.0)
                        .offset(x: shakeOffset)
                        .animation(.spring(response: 0.35, dampingFraction: 0.5), value: isOpened)
                }
                .padding(.top, 4)
                .onTapGesture {
                    if !isOpened {
                        openChest()
                    }
                }

                if !isOpened {
                    VStack(spacing: 6) {
                        Text("You Found a Surprise Chest! 🎁")
                            .font(.system(size: 20, weight: .bold, design: .rounded))
                            .multilineTextAlignment(.center)

                        Text("Tap the chest to reveal your exclusive supporter reward")
                            .font(.system(size: 13))
                            .foregroundColor(.secondary)
                            .multilineTextAlignment(.center)
                    }

                    Button(action: openChest) {
                        Text("Tap to Open 🔓")
                            .font(.system(size: 15, weight: .bold))
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 14)
                            .background(
                                LinearGradient(colors: [.purple, .indigo], startPoint: .leading, endPoint: .trailing)
                            )
                            .cornerRadius(16)
                    }
                } else {
                    VStack(spacing: 6) {
                        Text("VIP Supporter Status! 🌟")
                            .font(.system(size: 21, weight: .heavy, design: .rounded))
                            .multilineTextAlignment(.center)

                        Text("You've unlocked the Founding Member Perk! Leave a 5-star review on the App Store to permanently link it.")
                            .font(.system(size: 13))
                            .foregroundColor(.secondary)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal, 4)
                    }
                    .transition(.scale.combined(with: .opacity))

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
                                Text("⭐️ Rate 5 Stars to Claim")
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
                    .transition(.opacity)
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
                ConfettiView(count: 60)
            }
        }
    }

    private func openChest() {
        if config.enableHaptics {
            HapticsManager.notification(type: .success)
        }
        withAnimation {
            isOpened = true
            showConfetti = true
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
