import SwiftUI

/// Style 14: Milestone Achievement Celebration Rating Modal.
/// Prompts users for rating at peak joy moments (e.g., reaching a milestone/streak).
public struct MilestoneCelebrationPopup: View {
    public var config: RatingPopupConfiguration
    public var onRate: (Double) -> Void
    public var onDismiss: () -> Void

    @State private var rating: Int = 5
    @State private var showConfetti: Bool = true
    @State private var badgeScale: CGFloat = 0.7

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
        ZStack {
            VStack(spacing: 20) {
                // Milestone Badge
                ZStack {
                    Circle()
                        .fill(
                            LinearGradient(
                                colors: [Color.yellow, Color.orange],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .frame(width: 86, height: 86)
                        .shadow(color: Color.orange.opacity(0.4), radius: 14, y: 6)
                        .scaleEffect(badgeScale)

                    Image(systemName: config.milestoneIcon)
                        .font(.system(size: 40))
                        .foregroundColor(.white)
                        .scaleEffect(badgeScale)
                }
                .padding(.top, 4)

                // Copy
                VStack(spacing: 8) {
                    Text(config.milestoneTitle)
                        .font(.system(size: 22, weight: .heavy, design: .rounded))
                        .multilineTextAlignment(.center)

                    Text(config.milestoneSubtitle)
                        .font(.system(size: 13))
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 8)
                }

                // Interactive 5 Stars
                HStack(spacing: 12) {
                    ForEach(1...5, id: \.self) { star in
                        Image(systemName: star <= rating ? "star.fill" : "star")
                            .font(.system(size: 32))
                            .foregroundColor(star <= rating ? .yellow : Color.popupGray4)
                            .scaleEffect(rating == star ? 1.25 : 1.0)
                            .shadow(color: star <= rating ? .yellow.opacity(0.5) : .clear, radius: 6)
                            .onTapGesture {
                                if config.enableHaptics {
                                    HapticsManager.selection()
                                }
                                withAnimation(.spring(response: 0.3, dampingFraction: 0.5)) {
                                    rating = star
                                }
                            }
                    }
                }
                .padding(.vertical, 4)

                // Submit Button
                VStack(spacing: 10) {
                    Button(action: {
                        if config.enableHaptics {
                            HapticsManager.notification(type: .success)
                        }
                        onRate(Double(rating))
                    }) {
                        Text("Claim & Submit")
                            .font(.system(size: 16, weight: .bold))
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 14)
                            .background(
                                LinearGradient(
                                    colors: [Color.orange, Color.pink],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .cornerRadius(16)
                            .shadow(color: Color.orange.opacity(0.4), radius: 10, y: 5)
                    }

                    Button("Dismiss") {
                        onDismiss()
                    }
                    .font(.system(size: 13))
                    .foregroundColor(.secondary)
                }
            }
            .padding(24)
            .frame(maxWidth: 350)
            .background(
                RoundedRectangle(cornerRadius: config.cornerRadius, style: .continuous)
                    .fill(config.cardBackgroundColor ?? Color.popupCardBackground)
                    .shadow(color: Color.orange.opacity(0.2), radius: 26, x: 0, y: 12)
            )

            if showConfetti {
                ConfettiView(count: 50)
            }
        }
        .onAppear {
            withAnimation(.spring(response: 0.5, dampingFraction: 0.55)) {
                badgeScale = 1.0
            }
        }
    }
}

#Preview { MilestoneCelebrationPopup(config: .init()) { _ in } onDismiss: { } }
