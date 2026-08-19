import SwiftUI

/// Style 10: Glassmorphic Floating Neon Card with frosted material and vibrant glowing stars.
public struct GlassmorphicPopup: View {
    public var config: RatingPopupConfiguration
    public var onRate: (Double) -> Void
    public var onDismiss: () -> Void

    @State private var rating: Int = 5
    @State private var glowOpacity: Double = 0.6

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
            // Ambient Neon Glow under card
            RoundedRectangle(cornerRadius: 32)
                .fill(
                    LinearGradient(
                        colors: [Color.indigo.opacity(0.45), Color.purple.opacity(0.4), Color.pink.opacity(0.3)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .blur(radius: 28)
                .padding(-10)

            VStack(spacing: 22) {
                // Header Glass Icon
                ZStack {
                    Circle()
                        .fill(
                            LinearGradient(
                                colors: [Color.white.opacity(0.2), Color.white.opacity(0.05)],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .frame(width: 72, height: 72)
                        .overlay(
                            Circle()
                                .stroke(Color.white.opacity(0.3), lineWidth: 1)
                        )

                    Image(systemName: "sparkles")
                        .font(.system(size: 32))
                        .foregroundStyle(
                            LinearGradient(colors: [.cyan, .purple, .pink], startPoint: .topLeading, endPoint: .bottomTrailing)
                        )
                }

                // Copy
                VStack(spacing: 6) {
                    Text(config.title.isEmpty ? "How's your experience?" : config.title)
                        .font(.system(size: 21, weight: .bold, design: .rounded))
                        .foregroundColor(.primary)

                    Text(config.subtitle)
                        .font(.system(size: 13))
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 10)
                }

                // Glowing Neon Stars
                HStack(spacing: 12) {
                    ForEach(1...5, id: \.self) { star in
                        Image(systemName: star <= rating ? "star.fill" : "star")
                            .font(.system(size: 32))
                            .foregroundStyle(
                                star <= rating
                                ? LinearGradient(colors: [.yellow, .orange], startPoint: .top, endPoint: .bottom)
                                : LinearGradient(colors: [Color.gray.opacity(0.4), Color.gray.opacity(0.3)], startPoint: .top, endPoint: .bottom)
                            )
                            .shadow(color: star <= rating ? Color.yellow.opacity(0.6) : .clear, radius: 10)
                            .scaleEffect(rating == star ? 1.25 : 1.0)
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

                // Neon Action Button
                VStack(spacing: 10) {
                    Button(action: {
                        if config.enableHaptics {
                            HapticsManager.notification(type: .success)
                        }
                        onRate(Double(rating))
                    }) {
                        Text("Send Feedback ✨")
                            .font(.system(size: 16, weight: .bold))
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 14)
                            .background(
                                LinearGradient(
                                    colors: [Color.indigo, Color.purple, Color.pink],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .cornerRadius(16)
                            .shadow(color: Color.indigo.opacity(0.5), radius: 12, y: 6)
                    }

                    Button("Close") {
                        onDismiss()
                    }
                    .font(.system(size: 13))
                    .foregroundColor(.secondary)
                }
            }
            .padding(26)
            .frame(maxWidth: 350)
            .background(.ultraThinMaterial)
            .clipShape(RoundedRectangle(cornerRadius: 32, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: 32, style: .continuous)
                    .stroke(
                        LinearGradient(
                            colors: [Color.white.opacity(0.6), Color.white.opacity(0.1), Color.indigo.opacity(0.3)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        ),
                        lineWidth: 1.5
                    )
            )
        }
    }
}

#Preview { GlassmorphicPopup(config: .init()) { _ in } onDismiss: { } }
