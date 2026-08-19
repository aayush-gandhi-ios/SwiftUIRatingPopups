import SwiftUI

/// Style 12: Aspect Breakdown Multi-Criteria Rating Popup.
/// Evaluates specific features/aspects and calculates an aggregate score.
public struct AspectBreakdownPopup: View {
    public var config: RatingPopupConfiguration
    public var onAspectsSubmitted: (RatingFeedbackResult) -> Void
    public var onDismiss: () -> Void

    @State private var ratings: [String: Int] = [:]

    private var categories: [String] {
        config.aspectCategories.isEmpty
        ? ["Design & UI", "Performance", "Features", "Reliability"]
        : config.aspectCategories
    }

    private var averageScore: Double {
        guard !ratings.isEmpty else { return 5.0 }
        let total = ratings.values.reduce(0, +)
        return Double(total) / Double(ratings.count)
    }

    public init(
        config: RatingPopupConfiguration = .default,
        onAspectsSubmitted: @escaping (RatingFeedbackResult) -> Void,
        onDismiss: @escaping () -> Void
    ) {
        self.config = config
        self.onAspectsSubmitted = onAspectsSubmitted
        self.onDismiss = onDismiss
    }

    public var body: some View {
        VStack(spacing: 18) {
            // Header with Average Score
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Rate Key Areas")
                        .font(.system(size: 19, weight: .bold, design: .rounded))

                    Text("Help us pinpoint where to focus")
                        .font(.system(size: 13))
                        .foregroundColor(.secondary)
                }

                Spacer()

                // Computed Avg Score
                VStack(spacing: 2) {
                    Text(String(format: "%.1f", averageScore))
                        .font(.system(size: 22, weight: .heavy, design: .rounded))
                        .foregroundColor(config.accentColor)

                    Text("Overall")
                        .font(.system(size: 10, weight: .semibold))
                        .foregroundColor(.secondary)
                }
                .padding(.horizontal, 10)
                .padding(.vertical, 6)
                .background(config.accentColor.opacity(0.12))
                .cornerRadius(12)
            }

            Divider()

            // Aspect Rows
            VStack(spacing: 14) {
                ForEach(categories, id: \.self) { category in
                    AspectRatingRow(
                        category: category,
                        rating: ratings[category] ?? 5,
                        enableHaptics: config.enableHaptics
                    ) { newRating in
                        ratings[category] = newRating
                    }
                }
            }
            .onAppear {
                if ratings.isEmpty {
                    for cat in categories {
                        ratings[cat] = 5
                    }
                }
            }

            // Submit Button
            VStack(spacing: 8) {
                Button(action: {
                    if config.enableHaptics {
                        HapticsManager.notification(type: .success)
                    }
                    let result = RatingFeedbackResult(
                        style: .aspectBreakdown,
                        rating: averageScore,
                        aspectRatings: ratings
                    )
                    onAspectsSubmitted(result)
                }) {
                    Text("Submit Breakdown")
                        .font(.system(size: 15, weight: .semibold))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 13)
                        .background(config.accentColor)
                        .cornerRadius(14)
                }

                Button("Cancel") {
                    onDismiss()
                }
                .font(.system(size: 13))
                .foregroundColor(.secondary)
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

private struct AspectRatingRow: View {
    let category: String
    let rating: Int
    let enableHaptics: Bool
    let onSelect: (Int) -> Void

    var body: some View {
        HStack {
            Text(category)
                .font(.system(size: 14, weight: .medium))

            Spacer()

            HStack(spacing: 6) {
                ForEach(1...5, id: \.self) { star in
                    Image(systemName: star <= rating ? "star.fill" : "star")
                        .font(.system(size: 18))
                        .foregroundColor(star <= rating ? .yellow : Color.popupGray4)
                        .onTapGesture {
                            if enableHaptics {
                                HapticsManager.selection()
                            }
                            onSelect(star)
                        }
                }
            }
        }
    }
}

#Preview { AspectBreakdownPopup { _ in } onDismiss: { } }
