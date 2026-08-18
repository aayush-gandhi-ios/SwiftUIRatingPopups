import SwiftUI
#if os(iOS)
import StoreKit
#endif

/// Style 28: Social Proof Testimonials Wall Popup.
/// Uses the Herd Behavior psychological trigger to encourage users to follow thousands of 5-star reviews.
public struct SocialProofWallPopup: View {
    public var config: RatingPopupConfiguration
    public var onRate: (Double) -> Void
    public var onDismiss: () -> Void

    @State private var activeTestimonialIndex: Int = 0

    private let reviews = [
        (quote: "Hands down the best app in this category. Fast, beautiful, and reliable!", author: "Sarah M. • Verified User"),
        (quote: "Finally an app that respects my time. The developer truly listens to feedback!", author: "Alex R. • Power User"),
        (quote: "Couldn't imagine my daily routine without this anymore. Easy 5 stars!", author: "David K. • Daily User")
    ]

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
            // Header Rating Badge
            VStack(spacing: 6) {
                HStack(spacing: 4) {
                    ForEach(1...5, id: \.self) { _ in
                        Image(systemName: "star.fill")
                            .font(.system(size: 16))
                            .foregroundColor(.yellow)
                    }
                }

                Text("Join 15,000+ 5-Star Users 🌟")
                    .font(.system(size: 20, weight: .bold, design: .rounded))
                    .multilineTextAlignment(.center)

                Text("See what our community is saying on the App Store")
                    .font(.system(size: 12))
                    .foregroundColor(.secondary)
            }

            // Testimonial Card Carousel
            TabView(selection: $activeTestimonialIndex) {
                ForEach(reviews.indices, id: \.self) { idx in
                    let item = reviews[idx]
                    VStack(alignment: .leading, spacing: 8) {
                        Image(systemName: "quote.opening")
                            .font(.system(size: 14))
                            .foregroundColor(config.accentColor)

                        Text(item.quote)
                            .font(.system(size: 13, weight: .medium, design: .rounded))
                            .lineSpacing(2)

                        Text("— \(item.author)")
                            .font(.system(size: 11, weight: .semibold))
                            .foregroundColor(.secondary)
                    }
                    .padding(14)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color.popupSecondaryBackground)
                    .cornerRadius(14)
                    .tag(idx)
                }
            }
            #if os(iOS)
            .tabViewStyle(.page(indexDisplayMode: .automatic))
            #endif
            .frame(height: 125)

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
                        Text("⭐️ Add My 5-Star Review")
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

                Button("Dismiss") {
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
