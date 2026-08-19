import SwiftUI

/// Style 7: Net Promoter Score (NPS 0-10) with Detractor/Passive/Promoter zones.
public struct NPSScorePopup: View {
    public var config: RatingPopupConfiguration
    public var onRate: (Double, String) -> Void
    public var onDismiss: () -> Void

    @State private var selectedScore: Int? = 10

    public init(
        config: RatingPopupConfiguration = .default,
        onRate: @escaping (Double, String) -> Void,
        onDismiss: @escaping () -> Void
    ) {
        self.config = config
        self.onRate = onRate
        self.onDismiss = onDismiss
    }

    private var sentimentType: (label: String, color: Color) {
        guard let score = selectedScore else {
            return ("Select a score", .secondary)
        }
        if score >= 9 {
            return ("Promoter (Extremely Likely) 🚀", .green)
        } else if score >= 7 {
            return ("Passive (Neutral) 😐", .orange)
        } else {
            return ("Detractor (Unlikely) ⚠️", .red)
        }
    }

    private func scoreColor(for score: Int) -> Color {
        if score >= 9 { return .green }
        if score >= 7 { return .orange }
        return .red
    }

    public var body: some View {
        VStack(spacing: 20) {
            // Header
            VStack(spacing: 6) {
                Text("How likely are you to recommend us?")
                    .font(.system(size: 19, weight: .bold, design: .rounded))
                    .multilineTextAlignment(.center)

                Text("To a friend, colleague, or teammate")
                    .font(.system(size: 13))
                    .foregroundColor(.secondary)
            }

            // NPS 0-10 Selector Grid/Row
            VStack(spacing: 10) {
                HStack(spacing: 5) {
                    ForEach(0...10, id: \.self) { score in
                        let isSelected = selectedScore == score
                        Button(action: {
                            if config.enableHaptics {
                                HapticsManager.selection()
                            }
                            withAnimation(.spring(response: 0.25)) {
                                selectedScore = score
                            }
                        }) {
                            Text("\(score)")
                                .font(.system(size: 13, weight: isSelected ? .bold : .medium))
                                .frame(maxWidth: .infinity)
                                .frame(height: 38)
                                .background(
                                    isSelected
                                    ? scoreColor(for: score)
                                    : Color.popupSecondaryBackground
                                )
                                .foregroundColor(isSelected ? .white : .primary)
                                .cornerRadius(8)
                                .scaleEffect(isSelected ? 1.08 : 1.0)
                        }
                        .buttonStyle(.plain)
                    }
                }

                // Range Labels
                HStack {
                    Text("0: Not at all")
                        .font(.system(size: 11))
                        .foregroundColor(.secondary)
                    Spacer()
                    Text("10: Extremely likely")
                        .font(.system(size: 11))
                        .foregroundColor(.secondary)
                }
            }

            // Live Sentiment Classification Badge
            HStack(spacing: 6) {
                Circle()
                    .fill(sentimentType.color)
                    .frame(width: 8, height: 8)

                Text(sentimentType.label)
                    .font(.system(size: 13, weight: .semibold, design: .rounded))
                    .foregroundColor(sentimentType.color)
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 6)

            // Actions
            VStack(spacing: 8) {
                Button(action: {
                    guard let score = selectedScore else { return }
                    if config.enableHaptics {
                        HapticsManager.notification(type: .success)
                    }
                    onRate(Double(score), sentimentType.label)
                }) {
                    Text(config.positiveActionTitle)
                        .font(.system(size: 15, weight: .semibold))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 13)
                        .background(
                            selectedScore != nil
                            ? AnyView(config.accentColor)
                            : AnyView(Color.gray.opacity(0.3))
                        )
                        .cornerRadius(14)
                }
                .disabled(selectedScore == nil)

                Button("Not Now") {
                    onDismiss()
                }
                .font(.system(size: 13))
                .foregroundColor(.secondary)
            }
        }
        .padding(24)
        .frame(maxWidth: 380)
        .background(
            RoundedRectangle(cornerRadius: config.cornerRadius, style: .continuous)
                .fill(config.cardBackgroundColor ?? Color.popupCardBackground)
                .shadow(color: Color.black.opacity(0.14), radius: 24, x: 0, y: 10)
        )
        .padding(16)
    }
}

#Preview { NPSScorePopup(config: .init()) { _, _ in } onDismiss: { } }
