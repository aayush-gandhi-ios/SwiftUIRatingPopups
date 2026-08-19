import SwiftUI
#if os(iOS)
import StoreKit
#endif

/// Style 21: Founder Support & Negative Review Interceptor Popup.
/// Intercepts negative feedback and redirects to 1-tap direct founder support, while funneling 5 stars to the App Store.
public struct SmartNegativeInterceptorPopup: View {
    public var config: RatingPopupConfiguration
    public var onRate: (Double) -> Void
    public var onReviewSubmitted: (RatingFeedbackResult) -> Void
    public var onDismiss: () -> Void

    @State private var rating: Int = 5
    @State private var step: Int = 1 // 1: Initial, 2: 5-Star App Store, 3: Negative Interceptor
    @State private var feedbackText: String = ""

    public init(
        config: RatingPopupConfiguration = .default,
        onRate: @escaping (Double) -> Void,
        onReviewSubmitted: @escaping (RatingFeedbackResult) -> Void,
        onDismiss: @escaping () -> Void
    ) {
        self.config = config
        self.onRate = onRate
        self.onReviewSubmitted = onReviewSubmitted
        self.onDismiss = onDismiss
    }

    public var body: some View {
        VStack(spacing: 20) {
            if step == 1 {
                initialQuestionView
            } else if step == 2 {
                positiveAppStoreView
            } else {
                founderSupportView
            }
        }
        .padding(24)
        .frame(maxWidth: 350)
        .background(
            RoundedRectangle(cornerRadius: config.cornerRadius, style: .continuous)
                .fill(config.cardBackgroundColor ?? Color.popupCardBackground)
                .shadow(color: Color.black.opacity(0.15), radius: 26, x: 0, y: 12)
        )
        .animation(.spring(response: 0.35, dampingFraction: 0.75), value: step)
    }

    // Step 1: Initial Question
    private var initialQuestionView: some View {
        VStack(spacing: 18) {
            ZStack {
                Circle()
                    .fill(config.accentColor.opacity(0.15))
                    .frame(width: 72, height: 72)

                Image(systemName: "shield.checkered")
                    .font(.system(size: 34))
                    .foregroundColor(config.accentColor)
            }

            VStack(spacing: 6) {
                Text(config.title)
                    .font(.system(size: 20, weight: .bold, design: .rounded))
                    .multilineTextAlignment(.center)

                Text("How would you rate our app today?")
                    .font(.system(size: 13))
                    .foregroundColor(.secondary)
            }

            // 5 Big Stars
            HStack(spacing: 12) {
                ForEach(1...5, id: \.self) { star in
                    Image(systemName: star <= rating ? "star.fill" : "star")
                        .font(.system(size: 34))
                        .foregroundColor(star <= rating ? .yellow : Color.popupGray4)
                        .scaleEffect(rating == star ? 1.25 : 1.0)
                        .onTapGesture {
                            if config.enableHaptics {
                                HapticsManager.selection()
                            }
                            rating = star
                            DispatchQueue.main.asyncAfter(deadline: .now() + 0.35) {
                                if star >= 5 {
                                    step = 2
                                } else {
                                    step = 3
                                }
                            }
                        }
                }
            }
            .padding(.vertical, 6)

            Button("Not Now") {
                onDismiss()
            }
            .font(.system(size: 13))
            .foregroundColor(.secondary)
        }
    }

    // Step 2: 5 Stars -> App Store
    private var positiveAppStoreView: some View {
        VStack(spacing: 18) {
            ZStack {
                Circle()
                    .fill(Color.yellow.opacity(0.15))
                    .frame(width: 74, height: 74)

                Image(systemName: "star.fill")
                    .font(.system(size: 40))
                    .foregroundColor(.yellow)
            }

            VStack(spacing: 6) {
                Text("You're The Best! 🌟")
                    .font(.system(size: 21, weight: .bold, design: .rounded))

                Text("Would you mind posting your 5-star review on the App Store? It takes 10 seconds and helps us tremendously!")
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
                    onRate(5.0)
                }) {
                    HStack(spacing: 6) {
                        Image(systemName: "arrow.up.forward.app")
                        Text("Rate 5 Stars on App Store ⭐️")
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

    // Step 3: <5 Stars -> Founder Support Interceptor
    private var founderSupportView: some View {
        VStack(spacing: 16) {
            ZStack {
                Circle()
                    .fill(Color.orange.opacity(0.15))
                    .frame(width: 64, height: 64)

                Image(systemName: "bubble.left.and.exclamationmark.bubble.right.fill")
                    .font(.system(size: 28))
                    .foregroundColor(.orange)
            }

            VStack(spacing: 4) {
                Text("Let Our Founder Fix It! 🛠️")
                    .font(.system(size: 18, weight: .bold, design: .rounded))

                Text("Before you rate on the App Store, please tell us what went wrong so we can fix it directly for you.")
                    .font(.system(size: 12))
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
            }

            TextField("Tell us what went wrong...", text: $feedbackText)
                .font(.system(size: 13))
                .padding(10)
                .background(Color.popupSecondaryBackground)
                .cornerRadius(10)

            VStack(spacing: 8) {
                Button(action: {
                    if config.enableHaptics {
                        HapticsManager.notification(type: .success)
                    }
                    let result = RatingFeedbackResult(
                        style: .smartNegativeInterceptor,
                        rating: Double(rating),
                        reviewText: feedbackText
                    )
                    onReviewSubmitted(result)
                }) {
                    Text("Send to Founder & Team")
                        .font(.system(size: 14, weight: .bold))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 12)
                        .background(Color.orange)
                        .cornerRadius(12)
                }

                Button("Dismiss") {
                    onDismiss()
                }
                .font(.system(size: 12))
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

#Preview { SmartNegativeInterceptorPopup(config: .init()) { _ in } onReviewSubmitted: { _ in } onDismiss: { } }
