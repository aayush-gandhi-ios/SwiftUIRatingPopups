import SwiftUI

/// Style 11: Compact Floating Toast / Pill Bar for non-intrusive inline rating.
public struct CompactPillToastPopup: View {
    public var config: RatingPopupConfiguration
    public var onRate: (Double) -> Void
    public var onDismiss: () -> Void

    @State private var ratedStar: Int? = nil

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
        HStack(spacing: 12) {
            // Icon
            ZStack {
                Circle()
                    .fill(config.accentColor.opacity(0.15))
                    .frame(width: 38, height: 38)

                Image(systemName: "star.fill")
                    .font(.system(size: 16))
                    .foregroundColor(config.accentColor)
            }

            if let star = ratedStar {
                Text("Thank you for \(star) ⭐️!")
                    .font(.system(size: 14, weight: .semibold, design: .rounded))
                    .foregroundColor(config.accentColor)
                    .transition(.opacity.combined(with: .scale))
            } else {
                VStack(alignment: .leading, spacing: 2) {
                    Text(config.title.isEmpty ? "Enjoying the app?" : config.title)
                        .font(.system(size: 13, weight: .bold))

                    // 5 Micro Stars
                    HStack(spacing: 6) {
                        ForEach(1...5, id: \.self) { star in
                            Image(systemName: "star.fill")
                                .font(.system(size: 16))
                                .foregroundColor(Color.popupGray4)
                                .onTapGesture {
                                    if config.enableHaptics {
                                        HapticsManager.notification(type: .success)
                                    }
                                    withAnimation(.spring(response: 0.3)) {
                                        ratedStar = star
                                    }
                                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.6) {
                                        onRate(Double(star))
                                    }
                                }
                        }
                    }
                }
            }

            Spacer()

            // Close button
            Button(action: onDismiss) {
                Image(systemName: "xmark")
                    .font(.system(size: 12, weight: .bold))
                    .foregroundColor(.secondary)
                    .padding(6)
                    .background(Color.popupSecondaryBackground)
                    .clipShape(Circle())
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .frame(maxWidth: 360)
        .background(
            Capsule()
                .fill(config.cardBackgroundColor ?? Color.popupCardBackground)
                .shadow(color: Color.black.opacity(0.12), radius: 18, x: 0, y: 8)
        )
        .overlay(
            Capsule()
                .stroke(Color.popupGray5, lineWidth: 1)
        )
    }
}

#Preview { CompactPillToastPopup(config: .init()) { _ in } onDismiss: { } }
