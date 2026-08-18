import SwiftUI

/// Style 3: Heart Pulse Rating Popup with rhythmic heartbeat animations and glowing particles.
public struct HeartPulsePopup: View {
    public var config: RatingPopupConfiguration
    public var onRate: (Double) -> Void
    public var onDismiss: () -> Void

    @State private var selectedHearts: Int = 0
    @State private var pulseScale: CGFloat = 1.0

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
        VStack(spacing: 22) {
            // Heart Icon Badge
            ZStack {
                Circle()
                    .fill(Color.pink.opacity(0.12))
                    .frame(width: 76, height: 76)
                    .scaleEffect(pulseScale)

                Image(systemName: "heart.fill")
                    .font(.system(size: 36))
                    .foregroundStyle(LinearGradient(colors: [.pink, .red], startPoint: .topLeading, endPoint: .bottomTrailing))
                    .scaleEffect(pulseScale)
            }
            .onAppear {
                withAnimation(.easeInOut(duration: 0.9).repeatForever(autoreverses: true)) {
                    pulseScale = 1.15
                }
            }

            VStack(spacing: 6) {
                Text(config.title.isEmpty ? "Show Some Love!" : config.title)
                    .font(.system(size: 20, weight: .bold, design: .rounded))

                Text("How much are you loving the experience so far?")
                    .font(.system(size: 14))
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
            }

            // Interactive Hearts
            HStack(spacing: 12) {
                ForEach(1...5, id: \.self) { index in
                    Button(action: {
                        if config.enableHaptics {
                            HapticsManager.impact(style: .medium)
                        }
                        withAnimation(.spring(response: 0.3, dampingFraction: 0.5)) {
                            selectedHearts = index
                        }
                    }) {
                        Image(systemName: index <= selectedHearts ? "heart.fill" : "heart")
                            .font(.system(size: 32))
                            .foregroundColor(index <= selectedHearts ? .pink : Color.popupGray4)
                            .scaleEffect(selectedHearts == index ? 1.3 : 1.0)
                            .shadow(color: index <= selectedHearts ? Color.pink.opacity(0.4) : .clear, radius: 6)
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(.vertical, 4)

            // Submit Button
            VStack(spacing: 10) {
                Button(action: {
                    guard selectedHearts > 0 else { return }
                    if config.enableHaptics {
                        HapticsManager.notification(type: .success)
                    }
                    onRate(Double(selectedHearts))
                }) {
                    HStack {
                        Image(systemName: "heart.fill")
                        Text("Send Love")
                    }
                    .font(.system(size: 16, weight: .bold))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14)
                    .background(
                        selectedHearts > 0
                        ? LinearGradient(colors: [.pink, .red], startPoint: .leading, endPoint: .trailing)
                        : LinearGradient(colors: [Color.gray.opacity(0.3), Color.gray.opacity(0.3)], startPoint: .leading, endPoint: .trailing)
                    )
                    .cornerRadius(16)
                }
                .disabled(selectedHearts == 0)

                Button("Maybe Later") {
                    onDismiss()
                }
                .font(.system(size: 14))
                .foregroundColor(.secondary)
            }
        }
        .padding(24)
        .frame(maxWidth: 340)
        .background(
            RoundedRectangle(cornerRadius: config.cornerRadius, style: .continuous)
                .fill(config.cardBackgroundColor ?? Color.popupCardBackground)
                .shadow(color: Color.pink.opacity(0.12), radius: 24, x: 0, y: 10)
        )
    }
}
