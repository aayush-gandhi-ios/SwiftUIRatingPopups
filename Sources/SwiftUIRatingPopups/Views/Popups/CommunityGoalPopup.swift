import SwiftUI
#if os(iOS)
import StoreKit
#endif

/// Style 18: Community Goal Milestone Popup.
/// Uses the psychological Goal Gradient Effect & Social Proof to motivate 5-star submissions.
public struct CommunityGoalPopup: View {
    public var config: RatingPopupConfiguration
    public var onRate: (Double) -> Void
    public var onDismiss: () -> Void

    @State private var currentCount: Int
    @State private var animatedProgress: CGFloat = 0.0
    @State private var showConfetti: Bool = false

    private var targetCount: Int { config.communityTargetCount }
    private var progressRatio: CGFloat {
        CGFloat(currentCount) / CGFloat(targetCount)
    }

    public init(
        config: RatingPopupConfiguration = .default,
        onRate: @escaping (Double) -> Void,
        onDismiss: @escaping () -> Void
    ) {
        self.config = config
        self._currentCount = State(initialValue: config.communityCurrentCount)
        self.onRate = onRate
        self.onDismiss = onDismiss
    }

    public var body: some View {
        ZStack {
            VStack(spacing: 18) {
                // Header Target Icon
                ZStack {
                    Circle()
                        .fill(Color.orange.opacity(0.15))
                        .frame(width: 76, height: 76)

                    Image(systemName: "flag.checkered.circle.fill")
                        .font(.system(size: 40))
                        .foregroundStyle(LinearGradient(colors: [.orange, .yellow], startPoint: .topLeading, endPoint: .bottomTrailing))
                }
                .padding(.top, 4)

                VStack(spacing: 6) {
                    Text("Help Us Hit \(targetCount) Reviews! 🎯")
                        .font(.system(size: 20, weight: .bold, design: .rounded))
                        .multilineTextAlignment(.center)

                    Text("We're on a community mission to reach \(targetCount) five-star reviews on the App Store.")
                        .font(.system(size: 13))
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 4)
                }

                // Progress Meter Box
                VStack(spacing: 8) {
                    HStack {
                        Text("\(currentCount) Ratings")
                            .font(.system(size: 13, weight: .bold, design: .rounded))
                            .foregroundColor(.orange)

                        Spacer()

                        Text("Goal: \(targetCount)")
                            .font(.system(size: 13, weight: .semibold, design: .rounded))
                            .foregroundColor(.secondary)
                    }

                    // Progress Bar
                    GeometryReader { geo in
                        ZStack(alignment: .leading) {
                            Capsule()
                                .fill(Color.popupSecondaryBackground)
                                .frame(height: 14)

                            Capsule()
                                .fill(
                                    LinearGradient(colors: [.orange, .yellow, .mint], startPoint: .leading, endPoint: .trailing)
                                )
                                .frame(width: max(14, animatedProgress * geo.size.width), height: 14)
                        }
                    }
                    .frame(height: 14)

                    HStack {
                        Text("\(targetCount - currentCount) reviews left to go!")
                            .font(.system(size: 11, weight: .medium))
                            .foregroundColor(.secondary)

                        Spacer()

                        Text("\(Int(progressRatio * 100))% Complete")
                            .font(.system(size: 11, weight: .bold))
                            .foregroundColor(.orange)
                    }
                }
                .padding(14)
                .background(Color.popupSecondaryBackground)
                .cornerRadius(16)

                // Action Buttons
                VStack(spacing: 10) {
                    Button(action: {
                        if config.enableHaptics {
                            HapticsManager.notification(type: .success)
                        }
                        showConfetti = true
                        currentCount += 1
                        withAnimation(.spring(response: 0.4)) {
                            animatedProgress = progressRatio
                        }
                        redirectToAppStore()
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.6) {
                            onRate(5.0)
                        }
                    }) {
                        HStack(spacing: 6) {
                            Image(systemName: "star.fill")
                            Text("Be Review #\(currentCount + 1) (5 ⭐️)")
                        }
                        .font(.system(size: 15, weight: .bold))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 14)
                        .background(
                            LinearGradient(colors: [.orange, .pink], startPoint: .leading, endPoint: .trailing)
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
            .padding(22)
            .frame(maxWidth: 350)
            .background(
                RoundedRectangle(cornerRadius: config.cornerRadius, style: .continuous)
                    .fill(config.cardBackgroundColor ?? Color.popupCardBackground)
                    .shadow(color: Color.orange.opacity(0.18), radius: 24, x: 0, y: 12)
            )
            .onAppear {
                withAnimation(.easeOut(duration: 0.8)) {
                    animatedProgress = progressRatio
                }
            }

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
