import SwiftUI

/// Style 2: Animated Emoji Mood Tracker with sentiment labels and bounce physics.
public struct EmojiReactionPopup: View {
    public var config: RatingPopupConfiguration
    public var onRate: (Double, String?) -> Void
    public var onDismiss: () -> Void

    @State private var selectedIndex: Int? = nil
    @State private var reviewText: String = ""
    @State private var showFeedbackField: Bool = false

    private struct MoodItem: Identifiable {
        let id: Int
        let emoji: String
        let label: String
        let color: Color
    }

    private let moods: [MoodItem] = [
        MoodItem(id: 1, emoji: "😡", label: "Terrible", color: .red),
        MoodItem(id: 2, emoji: "🙁", label: "Bad", color: .orange),
        MoodItem(id: 3, emoji: "😐", label: "Okay", color: .yellow),
        MoodItem(id: 4, emoji: "😊", label: "Good", color: .mint),
        MoodItem(id: 5, emoji: "🤩", label: "Loved it!", color: .green)
    ]

    public init(
        config: RatingPopupConfiguration = .default,
        onRate: @escaping (Double, String?) -> Void,
        onDismiss: @escaping () -> Void
    ) {
        self.config = config
        self.onRate = onRate
        self.onDismiss = onDismiss
    }

    public var body: some View {
        VStack(spacing: 22) {
            // Header
            VStack(spacing: 6) {
                Text(config.title)
                    .font(.system(size: 20, weight: .bold, design: .rounded))
                    .multilineTextAlignment(.center)

                Text(config.subtitle)
                    .font(.system(size: 14))
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
            }

            // Emojis Horizontal Bar
            HStack(spacing: 14) {
                ForEach(moods) { mood in
                    let isSelected = selectedIndex == mood.id
                    Button(action: {
                        if config.enableHaptics {
                            HapticsManager.selection()
                        }
                        withAnimation(.spring(response: 0.35, dampingFraction: 0.6)) {
                            selectedIndex = mood.id
                            showFeedbackField = mood.id <= 3
                        }
                    }) {
                        VStack(spacing: 6) {
                            Text(mood.emoji)
                                .font(.system(size: isSelected ? 44 : 32))
                                .scaleEffect(isSelected ? 1.2 : 1.0)
                                .shadow(color: isSelected ? mood.color.opacity(0.4) : .clear, radius: 8, y: 4)

                            Text(mood.label)
                                .font(.system(size: 11, weight: isSelected ? .bold : .regular))
                                .foregroundColor(isSelected ? mood.color : .secondary)
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 8)
                        .background(
                            RoundedRectangle(cornerRadius: 14)
                                .fill(isSelected ? mood.color.opacity(0.12) : Color.clear)
                        )
                    }
                    .buttonStyle(.plain)
                }
            }

            // Feedback field if mood is low
            if showFeedbackField {
                VStack(alignment: .leading, spacing: 6) {
                    Text("How can we make it better?")
                        .font(.system(size: 12, weight: .medium))
                        .foregroundColor(.secondary)

                    TextField("Optional notes or suggestions...", text: $reviewText)
                        .font(.system(size: 14))
                        .padding(10)
                        .background(Color.popupSecondaryBackground)
                        .cornerRadius(10)
                }
                .transition(.opacity.combined(with: .move(edge: .top)))
            }

            // Submit Button
            VStack(spacing: 8) {
                Button(action: {
                    guard let index = selectedIndex else { return }
                    if config.enableHaptics {
                        HapticsManager.notification(type: .success)
                    }
                    onRate(Double(index), reviewText.isEmpty ? nil : reviewText)
                }) {
                    Text(config.positiveActionTitle)
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 14)
                        .background(
                            selectedIndex != nil
                            ? AnyView(config.accentColor)
                            : AnyView(Color.gray.opacity(0.3))
                        )
                        .cornerRadius(14)
                }
                .disabled(selectedIndex == nil)

                Button("Dismiss") {
                    onDismiss()
                }
                .font(.system(size: 14))
                .foregroundColor(.secondary)
                .padding(.top, 2)
            }
        }
        .padding(24)
        .frame(maxWidth: 360)
        .background(
            RoundedRectangle(cornerRadius: config.cornerRadius, style: .continuous)
                .fill(config.cardBackgroundColor ?? Color.popupCardBackground)
                .shadow(color: Color.black.opacity(0.14), radius: 24, x: 0, y: 12)
        )
    }
}

#Preview { EmojiReactionPopup(config: .init()) { _, _ in } onDismiss: { } }
