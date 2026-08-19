import SwiftUI
#if os(iOS)
import StoreKit
#endif

/// Style 4: Smart Two-Step App Store Review Router.
/// High ratings (>= threshold) are routed to the App Store.
/// Low ratings (< threshold) are routed to an in-app constructive feedback form.
public struct SmartAppStorePopup: View {
    public var config: RatingPopupConfiguration
    public var onRate: (Double) -> Void
    public var onReviewSubmitted: (RatingFeedbackResult) -> Void
    public var onDismiss: () -> Void

    @State private var step: Int = 1 // 1: Initial Rating, 2: Positive App Store Prompt, 3: Internal Feedback Form
    @State private var selectedRating: Int = 5
    @State private var selectedTags: Set<String> = []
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
                initialRatingView
            } else if step == 2 {
                appStorePromptView
            } else {
                internalFeedbackView
            }
        }
        .padding(24)
        .frame(maxWidth: 360)
        .background(
            RoundedRectangle(cornerRadius: config.cornerRadius, style: .continuous)
                .fill(config.cardBackgroundColor ?? Color.popupCardBackground)
                .shadow(color: Color.black.opacity(0.15), radius: 25, x: 0, y: 12)
        )
        .animation(.spring(response: 0.4, dampingFraction: 0.75), value: step)
    }

    // MARK: - Step 1: Initial Rating
    private var initialRatingView: some View {
        VStack(spacing: 18) {
            ZStack {
                Circle()
                    .fill(config.accentColor.opacity(0.12))
                    .frame(width: 68, height: 68)

                Image(systemName: "hand.thumbsup.fill")
                    .font(.system(size: 28))
                    .foregroundColor(config.accentColor)
            }

            VStack(spacing: 6) {
                Text(config.title)
                    .font(.system(size: 20, weight: .bold, design: .rounded))
                    .multilineTextAlignment(.center)

                Text(config.subtitle)
                    .font(.system(size: 14))
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
            }

            HStack(spacing: 12) {
                ForEach(1...5, id: \.self) { star in
                    Image(systemName: star <= selectedRating ? "star.fill" : "star")
                        .font(.system(size: 32))
                        .foregroundColor(star <= selectedRating ? .yellow : Color.popupGray4)
                        .scaleEffect(selectedRating == star ? 1.25 : 1.0)
                        .onTapGesture {
                            if config.enableHaptics {
                                HapticsManager.selection()
                            }
                            selectedRating = star
                            onRate(Double(star))
                            
                            // Auto transition to step 2 or 3 after brief pause
                            DispatchQueue.main.asyncAfter(deadline: .now() + 0.35) {
                                if star >= config.appStoreThreshold {
                                    step = 2
                                } else {
                                    step = 3
                                }
                            }
                        }
                }
            }
            .padding(.vertical, 8)

            Button(config.negativeActionTitle) {
                onDismiss()
            }
            .font(.system(size: 14))
            .foregroundColor(.secondary)
        }
    }

    // MARK: - Step 2: Positive App Store Prompt
    private var appStorePromptView: some View {
        VStack(spacing: 18) {
            ZStack {
                Circle()
                    .fill(Color.yellow.opacity(0.15))
                    .frame(width: 72, height: 72)

                Image(systemName: "star.circle.fill")
                    .font(.system(size: 40))
                    .foregroundColor(.yellow)
            }

            VStack(spacing: 6) {
                Text("Thank You! 🌟")
                    .font(.system(size: 22, weight: .bold, design: .rounded))

                Text("Would you mind sharing your review on the App Store? It takes 10 seconds and helps us tremendously!")
                    .font(.system(size: 14))
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
            }

            VStack(spacing: 10) {
                Button(action: {
                    if config.enableHaptics {
                        HapticsManager.notification(type: .success)
                    }
                    redirectToAppStore()
                    let result = RatingFeedbackResult(
                        style: .smartAppStoreReview,
                        rating: Double(selectedRating),
                        didRequestAppStoreRedirect: true
                    )
                    onReviewSubmitted(result)
                }) {
                    HStack {
                        Image(systemName: "arrow.up.forward.app")
                        Text("Rate on App Store")
                    }
                    .font(.system(size: 16, weight: .bold))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14)
                    .background(config.accentColor)
                    .cornerRadius(14)
                }

                Button("No, Thanks") {
                    onDismiss()
                }
                .font(.system(size: 14))
                .foregroundColor(.secondary)
            }
        }
    }

    // MARK: - Step 3: Low Rating Internal Feedback Form
    private var internalFeedbackView: some View {
        VStack(spacing: 16) {
            VStack(spacing: 4) {
                Text("Help Us Improve 💬")
                    .font(.system(size: 18, weight: .bold, design: .rounded))

                Text("What didn't work well for you?")
                    .font(.system(size: 13))
                    .foregroundColor(.secondary)
            }

            // Quick Reason Tags
            FlowLayout(spacing: 6) {
                ForEach(config.availableTags, id: \.self) { (tag: String) in
                    let isSelected = selectedTags.contains(tag)
                    Button(action: {
                        if config.enableHaptics {
                            HapticsManager.selection()
                        }
                        if isSelected {
                            selectedTags.remove(tag)
                        } else {
                            selectedTags.insert(tag)
                        }
                    }) {
                        Text(tag)
                            .font(.system(size: 12, weight: isSelected ? .semibold : .regular))
                            .padding(.horizontal, 10)
                            .padding(.vertical, 6)
                            .background(isSelected ? config.accentColor.opacity(0.2) : Color.popupSecondaryBackground)
                            .foregroundColor(isSelected ? config.accentColor : .primary)
                            .cornerRadius(12)
                    }
                    .buttonStyle(.plain)
                }
            }

            // Detailed Feedback Box
            TextField(config.reviewPlaceholder, text: $feedbackText)
                .font(.system(size: 13))
                .padding(10)
                .background(Color.popupSecondaryBackground)
                .cornerRadius(10)

            // Submit Internal Feedback
            Button(action: {
                if config.enableHaptics {
                    HapticsManager.notification(type: .success)
                }
                let result = RatingFeedbackResult(
                    style: .smartAppStoreReview,
                    rating: Double(selectedRating),
                    reviewText: feedbackText,
                    selectedTags: Array(selectedTags)
                )
                onReviewSubmitted(result)
            }) {
                Text("Send Feedback")
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 12)
                    .background(config.accentColor)
                    .cornerRadius(12)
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

#Preview { SmartAppStorePopup(config: .init()) { _ in } onReviewSubmitted: { _ in } onDismiss: { } }
