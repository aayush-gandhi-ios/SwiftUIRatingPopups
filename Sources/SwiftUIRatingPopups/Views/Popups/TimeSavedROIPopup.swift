import SwiftUI
#if os(iOS)
import StoreKit
#endif

/// Style 24: Time Saved & Return on Investment (ROI) Rating Popup.
/// Quantifies the tangible value the app delivered before asking for a 5-star review.
public struct TimeSavedROIPopup: View {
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
            // Header
            VStack(spacing: 6) {
                Text("Your Productivity Impact 🚀")
                    .font(.system(size: 20, weight: .bold, design: .rounded))
                    .multilineTextAlignment(.center)

                Text("Here's what you accomplished with our app")
                    .font(.system(size: 13))
                    .foregroundColor(.secondary)
            }

            // Two ROI Metric Cards
            HStack(spacing: 12) {
                // Metric 1: Hours Saved
                VStack(spacing: 6) {
                    Image(systemName: "clock.badge.checkmark.fill")
                        .font(.system(size: 24))
                        .foregroundColor(.indigo)

                    Text(String(format: "~%.1f hrs", config.hoursSavedCount))
                        .font(.system(size: 18, weight: .heavy, design: .rounded))
                        .foregroundColor(.primary)

                    Text("Time Saved")
                        .font(.system(size: 11, weight: .medium))
                        .foregroundColor(.secondary)
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 14)
                .background(Color.popupSecondaryBackground)
                .cornerRadius(16)

                // Metric 2: Goals Crushed
                VStack(spacing: 6) {
                    Image(systemName: "checkmark.seal.fill")
                        .font(.system(size: 24))
                        .foregroundColor(.green)

                    Text("\(config.tasksCrushedCount)+")
                        .font(.system(size: 18, weight: .heavy, design: .rounded))
                        .foregroundColor(.primary)

                    Text("Actions Done")
                        .font(.system(size: 11, weight: .medium))
                        .foregroundColor(.secondary)
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 14)
                .background(Color.popupSecondaryBackground)
                .cornerRadius(16)
            }

            Text("If we made your daily life easier, a 5-star review helps us continue shipping powerful updates!")
                .font(.system(size: 13))
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 4)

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
                        Text("⭐️ Rate 5 Stars on App Store")
                    }
                    .font(.system(size: 15, weight: .bold))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14)
                    .background(
                        LinearGradient(colors: [config.accentColor, config.secondaryAccentColor], startPoint: .leading, endPoint: .trailing)
                    )
                    .cornerRadius(16)
                    .shadow(color: config.accentColor.opacity(0.35), radius: 10, y: 5)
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
                .shadow(color: Color.black.opacity(0.15), radius: 26, x: 0, y: 12)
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
