import SwiftUI

/// Style 13: Swipeable Tinder-Style Sentiment Card with interactive drag physics.
public struct SwipeableCardPopup: View {
    public var config: RatingPopupConfiguration
    public var onRate: (Double) -> Void
    public var onDismiss: () -> Void

    @State private var offset: CGSize = .zero
    @State private var isSwiped: Bool = false

    public init(
        config: RatingPopupConfiguration = .default,
        onRate: @escaping (Double) -> Void,
        onDismiss: @escaping () -> Void
    ) {
        self.config = config
        self.onRate = onRate
        self.onDismiss = onDismiss
    }

    private var rotationDegrees: Double {
        Double(offset.width / 15)
    }

    public var body: some View {
        VStack(spacing: 20) {
            // Drag Card Area
            ZStack {
                // Card Background
                RoundedRectangle(cornerRadius: 24, style: .continuous)
                    .fill(config.cardBackgroundColor ?? Color.popupSecondaryBackground)
                    .frame(height: 260)
                    .shadow(color: Color.black.opacity(0.1), radius: 16, y: 8)

                VStack(spacing: 16) {
                    // Visual App/Star Icon
                    ZStack {
                        Circle()
                            .fill(config.accentColor.opacity(0.15))
                            .frame(width: 70, height: 70)

                        Image(systemName: "hand.draw.fill")
                            .font(.system(size: 30))
                            .foregroundColor(config.accentColor)
                    }

                    VStack(spacing: 6) {
                        Text("Swipe Your Opinion")
                            .font(.system(size: 19, weight: .bold, design: .rounded))

                        Text("Swipe Right for Love ❤️\nSwipe Left for Needs Work 💬")
                            .font(.system(size: 13))
                            .foregroundColor(.secondary)
                            .multilineTextAlignment(.center)
                    }
                }
                .padding()

                // Right Swipe "LOVED IT" Stamp Badge
                if offset.width > 30 {
                    Text("LOVED IT! ❤️")
                        .font(.system(size: 22, weight: .heavy, design: .rounded))
                        .foregroundColor(.green)
                        .padding(.horizontal, 14)
                        .padding(.vertical, 8)
                        .overlay(
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(Color.green, lineWidth: 3)
                        )
                        .rotationEffect(.degrees(-15))
                        .opacity(Double(min(1.0, offset.width / 100)))
                        .offset(x: -40, y: -60)
                }

                // Left Swipe "NEEDS WORK" Stamp Badge
                if offset.width < -30 {
                    Text("NEEDS WORK 💬")
                        .font(.system(size: 20, weight: .heavy, design: .rounded))
                        .foregroundColor(.red)
                        .padding(.horizontal, 14)
                        .padding(.vertical, 8)
                        .overlay(
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(Color.red, lineWidth: 3)
                        )
                        .rotationEffect(.degrees(15))
                        .opacity(Double(min(1.0, -offset.width / 100)))
                        .offset(x: 40, y: -60)
                }
            }
            .offset(x: offset.width, y: offset.height * 0.2)
            .rotationEffect(.degrees(rotationDegrees))
            .gesture(
                DragGesture()
                    .onChanged { gesture in
                        offset = gesture.translation
                    }
                    .onEnded { gesture in
                        if gesture.translation.width > 120 {
                            // Swiped Right (Positive)
                            if config.enableHaptics {
                                HapticsManager.notification(type: .success)
                            }
                            withAnimation(.easeOut(duration: 0.3)) {
                                offset.width = 500
                            }
                            DispatchQueue.main.asyncAfter(deadline: .now() + 0.35) {
                                onRate(5.0)
                            }
                        } else if gesture.translation.width < -120 {
                            // Swiped Left (Negative)
                            if config.enableHaptics {
                                HapticsManager.impact(style: .medium)
                            }
                            withAnimation(.easeOut(duration: 0.3)) {
                                offset.width = -500
                            }
                            DispatchQueue.main.asyncAfter(deadline: .now() + 0.35) {
                                onRate(2.0)
                            }
                        } else {
                            // Spring Back
                            withAnimation(.spring(response: 0.35, dampingFraction: 0.6)) {
                                offset = .zero
                            }
                        }
                    }
            )

            // Alternative Tap Action Bar
            HStack(spacing: 24) {
                // Dislike
                Button(action: {
                    if config.enableHaptics {
                        HapticsManager.impact(style: .medium)
                    }
                    withAnimation(.easeOut(duration: 0.3)) {
                        offset.width = -500
                    }
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.35) {
                        onRate(2.0)
                    }
                }) {
                    Image(systemName: "xmark")
                        .font(.system(size: 20, weight: .bold))
                        .foregroundColor(.red)
                        .frame(width: 54, height: 54)
                        .background(Color.red.opacity(0.12))
                        .clipShape(Circle())
                }

                // Close / Dismiss
                Button(action: onDismiss) {
                    Text("Skip")
                        .font(.system(size: 13))
                        .foregroundColor(.secondary)
                }

                // Like
                Button(action: {
                    if config.enableHaptics {
                        HapticsManager.notification(type: .success)
                    }
                    withAnimation(.easeOut(duration: 0.3)) {
                        offset.width = 500
                    }
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.35) {
                        onRate(5.0)
                    }
                }) {
                    Image(systemName: "heart.fill")
                        .font(.system(size: 20, weight: .bold))
                        .foregroundColor(.green)
                        .frame(width: 54, height: 54)
                        .background(Color.green.opacity(0.12))
                        .clipShape(Circle())
                }
            }
        }
        .padding(22)
        .frame(maxWidth: 350)
        .background(
            RoundedRectangle(cornerRadius: config.cornerRadius, style: .continuous)
                .fill(config.cardBackgroundColor ?? Color.popupCardBackground)
                .shadow(color: Color.black.opacity(0.15), radius: 24, x: 0, y: 12)
        )
    }
}

#Preview { SwipeableCardPopup(config: .init()) { _ in } onDismiss: { } }
