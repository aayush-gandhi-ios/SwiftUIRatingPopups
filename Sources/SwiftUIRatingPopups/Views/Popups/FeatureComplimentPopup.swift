import SwiftUI
#if os(iOS)
import StoreKit
#endif

/// Style 19: Feature Gratitude & Cognitive Priming Popup.
/// Primes the user by asking which feature they love first, then seamlessly converts them to leave a 5-star review.
public struct FeatureComplimentPopup: View {
    public var config: RatingPopupConfiguration
    public var onRate: (Double, String) -> Void
    public var onDismiss: () -> Void

    @State private var selectedFeature: String? = nil
    @State private var isConverted: Bool = false

    private struct FeatureItem: Identifiable {
        let id: String
        let icon: String
        let title: String
        let color: Color
    }

    private let features: [FeatureItem] = [
        FeatureItem(id: "speed", icon: "bolt.fill", title: "Lightning Fast Speed", color: .orange),
        FeatureItem(id: "design", icon: "paintpalette.fill", title: "Sleek & Clean Design", color: .purple),
        FeatureItem(id: "privacy", icon: "lock.shield.fill", title: "Privacy & No Ads", color: .green),
        FeatureItem(id: "features", icon: "sparkles", title: "Smart Daily Features", color: .indigo)
    ]

    public init(
        config: RatingPopupConfiguration = .default,
        onRate: @escaping (Double, String) -> Void,
        onDismiss: @escaping () -> Void
    ) {
        self.config = config
        self.onRate = onRate
        self.onDismiss = onDismiss
    }

    public var body: some View {
        VStack(spacing: 18) {
            if !isConverted {
                primingView
            } else {
                conversionView
            }
        }
        .padding(24)
        .frame(maxWidth: 350)
        .background(
            RoundedRectangle(cornerRadius: config.cornerRadius, style: .continuous)
                .fill(config.cardBackgroundColor ?? Color.popupCardBackground)
                .shadow(color: Color.black.opacity(0.15), radius: 26, x: 0, y: 12)
        )
        .animation(.spring(response: 0.35, dampingFraction: 0.75), value: isConverted)
    }

    // Step 1: Feature Priming
    private var primingView: some View {
        VStack(spacing: 16) {
            VStack(spacing: 6) {
                Text("What made you smile? ✨")
                    .font(.system(size: 20, weight: .bold, design: .rounded))
                    .multilineTextAlignment(.center)

                Text("Pick what you enjoyed most in our app today")
                    .font(.system(size: 13))
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
            }

            VStack(spacing: 10) {
                ForEach(features) { feature in
                    Button(action: {
                        if config.enableHaptics {
                            HapticsManager.selection()
                        }
                        selectedFeature = feature.title
                        withAnimation {
                            isConverted = true
                        }
                    }) {
                        HStack(spacing: 12) {
                            ZStack {
                                RoundedRectangle(cornerRadius: 10)
                                    .fill(feature.color.opacity(0.15))
                                    .frame(width: 36, height: 36)

                                Image(systemName: feature.icon)
                                    .font(.system(size: 16))
                                    .foregroundColor(feature.color)
                            }

                            Text(feature.title)
                                .font(.system(size: 14, weight: .semibold))
                                .foregroundColor(.primary)

                            Spacer()

                            Image(systemName: "chevron.right")
                                .font(.system(size: 12, weight: .semibold))
                                .foregroundColor(.secondary)
                        }
                        .padding(10)
                        .background(Color.popupSecondaryBackground)
                        .cornerRadius(12)
                    }
                    .buttonStyle(.plain)
                }
            }

            Button("Skip") {
                onDismiss()
            }
            .font(.system(size: 13))
            .foregroundColor(.secondary)
        }
    }

    // Step 2: 5-Star Conversion
    private var conversionView: some View {
        VStack(spacing: 18) {
            ZStack {
                Circle()
                    .fill(Color.yellow.opacity(0.15))
                    .frame(width: 74, height: 74)

                Image(systemName: "star.fill")
                    .font(.system(size: 38))
                    .foregroundColor(.yellow)
            }

            VStack(spacing: 6) {
                Text("You Made Our Day! 🌟")
                    .font(.system(size: 20, weight: .bold, design: .rounded))

                Text("We're thrilled you love \(selectedFeature ?? "our app")! Would you mind sharing a quick 5-star review on the App Store?")
                    .font(.system(size: 13))
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
            }

            VStack(spacing: 10) {
                Button(action: {
                    if config.enableHaptics {
                        HapticsManager.notification(type: .success)
                    }
                    redirectToAppStore()
                    onRate(5.0, selectedFeature ?? "")
                }) {
                    HStack(spacing: 6) {
                        Image(systemName: "arrow.up.forward.app")
                        Text("⭐️ Rate 5 Stars on App Store")
                    }
                    .font(.system(size: 15, weight: .bold))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14)
                    .background(config.accentColor)
                    .cornerRadius(16)
                    .shadow(color: config.accentColor.opacity(0.35), radius: 10, y: 5)
                }

                Button("Later") {
                    onDismiss()
                }
                .font(.system(size: 13))
                .foregroundColor(.secondary)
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
