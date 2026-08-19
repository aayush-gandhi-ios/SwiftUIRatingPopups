import SwiftUI

/// Style 6: Detailed Review & Feedback Modal with stars, tags, and multi-line text review.
public struct DetailedReviewPopup: View {
    public var config: RatingPopupConfiguration
    public var onReviewSubmitted: (RatingFeedbackResult) -> Void
    public var onDismiss: () -> Void

    @State private var rating: Int = 5
    @State private var reviewText: String = ""
    @State private var selectedTags: Set<String> = []

    private let maxCharacters: Int = 250

    public init(
        config: RatingPopupConfiguration = .default,
        onReviewSubmitted: @escaping (RatingFeedbackResult) -> Void,
        onDismiss: @escaping () -> Void
    ) {
        self.config = config
        self.onReviewSubmitted = onReviewSubmitted
        self.onDismiss = onDismiss
    }

    public var body: some View {
        VStack(spacing: 16) {
            // Header
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Write a Review")
                        .font(.system(size: 20, weight: .bold, design: .rounded))

                    Text("We'd love to hear your thoughts!")
                        .font(.system(size: 13))
                        .foregroundColor(.secondary)
                }

                Spacer()

                Button(action: onDismiss) {
                    Image(systemName: "xmark.circle.fill")
                        .font(.system(size: 24))
                        .foregroundColor(Color.popupGray3)
                }
            }

            // Star Bar
            HStack(spacing: 8) {
                ForEach(1...5, id: \.self) { star in
                    Image(systemName: star <= rating ? "star.fill" : "star")
                        .font(.system(size: 26))
                        .foregroundColor(star <= rating ? .yellow : Color.popupGray4)
                        .onTapGesture {
                            if config.enableHaptics {
                                HapticsManager.selection()
                            }
                            rating = star
                        }
                }
                Spacer()
            }
            .padding(.vertical, 2)

            // Tags / Categories Flow Layout
            VStack(alignment: .leading, spacing: 8) {
                Text("What highlights your experience?")
                    .font(.system(size: 12, weight: .medium))
                    .foregroundColor(.secondary)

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
                                .background(isSelected ? config.accentColor.opacity(0.18) : Color.popupSecondaryBackground)
                                .foregroundColor(isSelected ? config.accentColor : .primary)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 12)
                                        .stroke(isSelected ? config.accentColor : Color.clear, lineWidth: 1)
                                )
                                .cornerRadius(12)
                        }
                        .buttonStyle(.plain)
                    }
                }
            }

            // Multiline Text Review Box
            VStack(alignment: .trailing, spacing: 4) {
                ZStack(alignment: .topLeading) {
                    if reviewText.isEmpty {
                        Text(config.reviewPlaceholder)
                            .font(.system(size: 13))
                            .foregroundColor(Color.popupPlaceholder)
                            .padding(.horizontal, 12)
                            .padding(.vertical, 10)
                    }

                    TextEditor(text: $reviewText)
                        .font(.system(size: 13))
                        .padding(6)
                        .background(Color.clear)
                }
                .frame(height: 80)
                .background(Color.popupSecondaryBackground)
                .cornerRadius(12)

                Text("\(reviewText.count)/\(maxCharacters)")
                    .font(.system(size: 11))
                    .foregroundColor(reviewText.count > maxCharacters ? .red : .secondary)
            }

            // Submit Button
            Button(action: {
                if config.enableHaptics {
                    HapticsManager.notification(type: .success)
                }
                let result = RatingFeedbackResult(
                    style: .detailedReview,
                    rating: Double(rating),
                    reviewText: reviewText.trimmingCharacters(in: .whitespacesAndNewlines),
                    selectedTags: Array(selectedTags)
                )
                onReviewSubmitted(result)
            }) {
                Text(config.positiveActionTitle)
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 13)
                    .background(config.accentColor)
                    .cornerRadius(14)
            }
        }
        .padding(22)
        .frame(maxWidth: 360)
        .background(
            RoundedRectangle(cornerRadius: config.cornerRadius, style: .continuous)
                .fill(config.cardBackgroundColor ?? Color.popupCardBackground)
                .shadow(color: Color.black.opacity(0.14), radius: 24, x: 0, y: 10)
        )
    }
}

#Preview { DetailedReviewPopup(config: .init()) { _ in } onDismiss: { } }
