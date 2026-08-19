import SwiftUI

/// Style 8: Gamified Confetti Delight Celebration Popup.
/// Rating 5 stars or submitting triggers real-time particle confetti explosions.
public struct ConfettiDelightPopup: View {
    public var config: RatingPopupConfiguration
    public var onRate: (Double) -> Void
    public var onDismiss: () -> Void

    @State private var rating: Int = 5
    @State private var showConfetti: Bool = false
    @State private var celebrationScale: CGFloat = 1.0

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
                // Trophy / Celebration Graphic
                ZStack {
                    Circle()
                        .fill(
                            LinearGradient(colors: [.yellow.opacity(0.3), .orange.opacity(0.3)], startPoint: .topLeading, endPoint: .bottomTrailing)
                        )
                        .frame(width: 84, height: 84)
                        .scaleEffect(celebrationScale)

                    Image(systemName: "party.popper.fill")
                        .font(.system(size: 38))
                        .foregroundStyle(LinearGradient(colors: [.yellow, .orange], startPoint: .topLeading, endPoint: .bottomTrailing))
                        .scaleEffect(celebrationScale)
                }
                .padding(.top, 6)

                VStack(spacing: 6) {
                    Text("You're Awesome! 🎉")
                        .font(.system(size: 22, weight: .heavy, design: .rounded))

                    Text("We're thrilled you're part of our community. How would you rate your journey?")
                        .font(.system(size: 13))
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 8)
                }

                // Interactive 5 Stars
                HStack(spacing: 12) {
                    ForEach(1...5, id: \.self) { star in
                        Image(systemName: star <= rating ? "star.fill" : "star")
                            .font(.system(size: 34))
                            .foregroundColor(star <= rating ? .yellow : Color.popupGray4)
                            .scaleEffect(rating == star ? 1.3 : 1.0)
                            .shadow(color: star <= rating ? .orange.opacity(0.4) : .clear, radius: 8)
                            .onTapGesture {
                                if config.enableHaptics {
                                    HapticsManager.impact(style: .medium)
                                }
                                withAnimation(.spring(response: 0.35, dampingFraction: 0.5)) {
                                    rating = star
                                    if star == 5 {
                                        triggerCelebration()
                                    }
                                }
                            }
                    }
                }
                .padding(.vertical, 4)

                // Action Buttons
                VStack(spacing: 10) {
                    Button(action: {
                        if config.enableHaptics {
                            HapticsManager.notification(type: .success)
                        }
                        triggerCelebration()
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.6) {
                            onRate(Double(rating))
                        }
                    }) {
                        HStack {
                            Image(systemName: "sparkles")
                            Text("Submit & Celebrate")
                        }
                        .font(.system(size: 16, weight: .bold))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 14)
                        .background(
                            LinearGradient(colors: [Color.orange, Color.pink], startPoint: .leading, endPoint: .trailing)
                        )
                        .cornerRadius(16)
                    }

                    Button("Later") {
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
                    .shadow(color: Color.orange.opacity(0.18), radius: 24, x: 0, y: 12)
            )

            // Confetti Overlay
            if showConfetti {
                ConfettiView(count: 60)
            }
        }
        .onAppear {
            if rating == 5 {
                triggerCelebration()
            }
        }
    }

    private func triggerCelebration() {
        showConfetti = true
        withAnimation(.spring(response: 0.3, dampingFraction: 0.4)) {
            celebrationScale = 1.2
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) {
            withAnimation(.spring(response: 0.3, dampingFraction: 0.6)) {
                celebrationScale = 1.0
            }
        }
    }
}

#Preview { ConfettiDelightPopup(config: .init()) { _ in } onDismiss: { } }
