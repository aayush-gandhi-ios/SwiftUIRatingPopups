import SwiftUI

/// Style 15: Bento Grid Feedback Hub with modular modern card tiles.
public struct BentoGridFeedbackPopup: View {
    public var config: RatingPopupConfiguration
    public var onFeedbackSubmitted: (RatingFeedbackResult) -> Void
    public var onDismiss: () -> Void

    @State private var rating: Int = 5
    @State private var selectedTags: Set<String> = []
    @State private var reviewText: String = ""
    @State private var isWritingReview: Bool = false

    private var moodEmoji: String {
        switch rating {
        case 5: return "🤩"
        case 4: return "😊"
        case 3: return "😐"
        case 2: return "🙁"
        default: return "😡"
        }
    }

    public init(
        config: RatingPopupConfiguration = .default,
        onFeedbackSubmitted: @escaping (RatingFeedbackResult) -> Void,
        onDismiss: @escaping () -> Void
    ) {
        self.config = config
        self.onFeedbackSubmitted = onFeedbackSubmitted
        self.onDismiss = onDismiss
    }

    public var body: some View {
        VStack(spacing: 16) {
            // Header
            HStack {
                VStack(alignment: .leading, spacing: 2) {
                    Text("Feedback Center")
                        .font(.system(size: 20, weight: .bold, design: .rounded))

                    Text("All-in-one experience review")
                        .font(.system(size: 12))
                        .foregroundColor(.secondary)
                }

                Spacer()

                Button(action: onDismiss) {
                    Image(systemName: "xmark.circle.fill")
                        .font(.system(size: 22))
                        .foregroundColor(Color.popupGray3)
                }
            }

            // Bento Grid
            VStack(spacing: 10) {
                // Top Row: Star Rating Tile + Mood Emoji Tile
                HStack(spacing: 10) {
                    // Tile 1: Star Rating
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Overall Score")
                            .font(.system(size: 11, weight: .bold))
                            .foregroundColor(.secondary)

                        HStack(spacing: 4) {
                            ForEach(1...5, id: \.self) { star in
                                Image(systemName: star <= rating ? "star.fill" : "star")
                                    .font(.system(size: 18))
                                    .foregroundColor(star <= rating ? .yellow : Color.popupGray4)
                                    .onTapGesture {
                                        if config.enableHaptics {
                                            HapticsManager.selection()
                                        }
                                        rating = star
                                    }
                            }
                        }
                    }
                    .padding(12)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color.popupSecondaryBackground)
                    .cornerRadius(16)

                    // Tile 2: Mood Emoji
                    VStack(spacing: 4) {
                        Text(moodEmoji)
                            .font(.system(size: 32))
                        
                        Text(rating >= 4 ? "Happy" : "Could improve")
                            .font(.system(size: 10, weight: .medium))
                            .foregroundColor(.secondary)
                    }
                    .frame(width: 90, height: 74)
                    .background(Color.popupSecondaryBackground)
                    .cornerRadius(16)
                }

                // Tile 3: Quick Tags
                VStack(alignment: .leading, spacing: 8) {
                    Text("Key Highlights")
                        .font(.system(size: 11, weight: .bold))
                        .foregroundColor(.secondary)

                    FlowLayout(spacing: 6) {
                        ForEach(Array(config.availableTags.prefix(4)), id: \.self) { (tag: String) in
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
                                    .font(.system(size: 11, weight: isSelected ? .semibold : .regular))
                                    .padding(.horizontal, 8)
                                    .padding(.vertical, 5)
                                    .background(isSelected ? config.accentColor.opacity(0.18) : Color.popupTertiaryBackground)
                                    .foregroundColor(isSelected ? config.accentColor : .primary)
                                    .cornerRadius(10)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }
                .padding(12)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color.popupSecondaryBackground)
                .cornerRadius(16)

                // Tile 4: Review Note Input
                VStack(alignment: .leading, spacing: 6) {
                    HStack {
                        Image(systemName: "pencil.line")
                            .font(.system(size: 12))
                            .foregroundColor(.secondary)

                        Text("Optional Note")
                            .font(.system(size: 11, weight: .bold))
                            .foregroundColor(.secondary)
                    }

                    TextField("Type any thoughts...", text: $reviewText)
                        .font(.system(size: 13))
                        .padding(8)
                        .background(Color.popupTertiaryBackground)
                        .cornerRadius(10)
                }
                .padding(12)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color.popupSecondaryBackground)
                .cornerRadius(16)
            }

            // Submit Button
            Button(action: {
                if config.enableHaptics {
                    HapticsManager.notification(type: .success)
                }
                let result = RatingFeedbackResult(
                    style: .bentoGridFeedback,
                    rating: Double(rating),
                    reviewText: reviewText.isEmpty ? nil : reviewText,
                    selectedTags: Array(selectedTags)
                )
                onFeedbackSubmitted(result)
            }) {
                Text(config.positiveActionTitle)
                    .font(.system(size: 15, weight: .bold))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 13)
                    .background(config.accentColor)
                    .cornerRadius(14)
            }
        }
        .padding(20)
        .frame(maxWidth: 360)
        .background(
            RoundedRectangle(cornerRadius: config.cornerRadius, style: .continuous)
                .fill(config.cardBackgroundColor ?? Color.popupCardBackground)
                .shadow(color: Color.black.opacity(0.14), radius: 24, x: 0, y: 10)
        )
    }
}

#Preview { BentoGridFeedbackPopup(config: .init()) { _ in } onDismiss: { } }
