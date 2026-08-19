import SwiftUI

/// Style 9: Quick Binary Thumbs Up / Down Sentiment with adaptive reason chips.
public struct ThumbsQuickPopup: View {
    public var config: RatingPopupConfiguration
    public var onRate: (Double, [String]) -> Void
    public var onDismiss: () -> Void

    @State private var sentiment: Int? = 1 // 1: Thumbs Up, 0: Thumbs Down
    @State private var selectedTags: Set<String> = []

    private let negativeTags = [
        "Confusing UI",
        "Too Slow",
        "Missing Feature",
        "Encountered Bug",
        "Pricing Issue"
    ]

    public init(
        config: RatingPopupConfiguration = .default,
        onRate: @escaping (Double, [String]) -> Void,
        onDismiss: @escaping () -> Void
    ) {
        self.config = config
        self.onRate = onRate
        self.onDismiss = onDismiss
    }

    public var body: some View {
        VStack(spacing: 20) {
            // Header
            VStack(spacing: 6) {
                Text(config.title.isEmpty ? "Quick Feedback" : config.title)
                    .font(.system(size: 19, weight: .bold, design: .rounded))

                Text("How has your overall experience been?")
                    .font(.system(size: 13))
                    .foregroundColor(.secondary)
            }

            // Big Thumbs Buttons
            HStack(spacing: 20) {
                // Thumbs Down
                Button(action: {
                    if config.enableHaptics {
                        HapticsManager.impact(style: .medium)
                    }
                    withAnimation(.spring(response: 0.35, dampingFraction: 0.7)) {
                        sentiment = 0
                    }
                }) {
                    VStack(spacing: 8) {
                        Image(systemName: "hand.thumbsdown.fill")
                            .font(.system(size: 32))
                            .foregroundColor(sentiment == 0 ? .red : .secondary)

                        Text("Needs Work")
                            .font(.system(size: 13, weight: sentiment == 0 ? .bold : .medium))
                            .foregroundColor(sentiment == 0 ? .red : .secondary)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16)
                    .background(sentiment == 0 ? Color.red.opacity(0.12) : Color.popupSecondaryBackground)
                    .cornerRadius(16)
                    .overlay(
                        RoundedRectangle(cornerRadius: 16)
                            .stroke(sentiment == 0 ? Color.red : Color.clear, lineWidth: 2)
                    )
                }
                .buttonStyle(.plain)

                // Thumbs Up
                Button(action: {
                    if config.enableHaptics {
                        HapticsManager.notification(type: .success)
                    }
                    withAnimation(.spring(response: 0.35, dampingFraction: 0.7)) {
                        sentiment = 1
                    }
                }) {
                    VStack(spacing: 8) {
                        Image(systemName: "hand.thumbsup.fill")
                            .font(.system(size: 32))
                            .foregroundColor(sentiment == 1 ? .green : .secondary)

                        Text("Loved It!")
                            .font(.system(size: 13, weight: sentiment == 1 ? .bold : .medium))
                            .foregroundColor(sentiment == 1 ? .green : .secondary)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16)
                    .background(sentiment == 1 ? Color.green.opacity(0.12) : Color.popupSecondaryBackground)
                    .cornerRadius(16)
                    .overlay(
                        RoundedRectangle(cornerRadius: 16)
                            .stroke(sentiment == 1 ? Color.green : Color.clear, lineWidth: 2)
                    )
                }
                .buttonStyle(.plain)
            }

            // Negative Feedback Reason Chips
            if sentiment == 0 {
                VStack(alignment: .leading, spacing: 8) {
                    Text("What went wrong? (Optional)")
                        .font(.system(size: 12, weight: .medium))
                        .foregroundColor(.secondary)

                    FlowLayout(spacing: 6) {
                        ForEach(negativeTags, id: \.self) { (tag: String) in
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
                                    .padding(.horizontal, 10)
                                    .padding(.vertical, 6)
                                    .background(isSelected ? Color.red.opacity(0.18) : Color.popupSecondaryBackground)
                                    .foregroundColor(isSelected ? .red : .primary)
                                    .cornerRadius(10)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }
                .transition(.opacity.combined(with: .move(edge: .top)))
            }

            // Submit Button
            if sentiment != nil {
                Button(action: {
                    guard let s = sentiment else { return }
                    if config.enableHaptics {
                        HapticsManager.notification(type: .success)
                    }
                    onRate(Double(s), Array(selectedTags))
                }) {
                    Text("Done")
                        .font(.system(size: 15, weight: .semibold))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 12)
                        .background(sentiment == 1 ? Color.green : config.accentColor)
                        .cornerRadius(12)
                }
                .transition(.scale.combined(with: .opacity))
            }

            Button("Skip") {
                onDismiss()
            }
            .font(.system(size: 13))
            .foregroundColor(.secondary)
        }
        .padding(22)
        .frame(maxWidth: 340)
        .background(
            RoundedRectangle(cornerRadius: config.cornerRadius, style: .continuous)
                .fill(config.cardBackgroundColor ?? Color.popupCardBackground)
                .shadow(color: Color.black.opacity(0.12), radius: 22, x: 0, y: 10)
        )
    }
}

#Preview { ThumbsQuickPopup(config: .init()) { _, _ in } onDismiss: { } }
