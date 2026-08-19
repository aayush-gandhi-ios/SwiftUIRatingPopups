import SwiftUI

/// Style 5: Minimalist Apple Bottom Sheet Rating Drawer with fluid star drag/tap bar.
public struct MinimalBottomSheetPopup: View {
    public var config: RatingPopupConfiguration
    public var onRate: (Double) -> Void
    public var onDismiss: () -> Void

    @State private var rating: Double = 5.0
    @State private var isDragging: Bool = false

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
        VStack(spacing: 18) {
            // Drag Indicator Handle
            Capsule()
                .fill(Color.popupGray4)
                .frame(width: 36, height: 5)
                .padding(.top, 8)

            // Title & Score Badge
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text(config.title)
                        .font(.system(size: 18, weight: .bold))

                    Text("Slide or tap to choose rating")
                        .font(.system(size: 13))
                        .foregroundColor(.secondary)
                }

                Spacer()

                // Numerical Badge
                HStack(spacing: 3) {
                    Text(String(format: "%.1f", rating))
                        .font(.system(size: 20, weight: .heavy, design: .rounded))
                        .foregroundColor(config.accentColor)
                    
                    Image(systemName: "star.fill")
                        .font(.system(size: 14))
                        .foregroundColor(.yellow)
                }
                .padding(.horizontal, 12)
                .padding(.vertical, 6)
                .background(config.accentColor.opacity(0.12))
                .cornerRadius(12)
            }

            // Interactive Star Bar with continuous drag support
            GeometryReader { geo in
                HStack(spacing: 8) {
                    ForEach(1...5, id: \.self) { star in
                        Image(systemName: Double(star) <= rating ? "star.fill" : (Double(star) - 0.5 <= rating ? "star.leadinghalf.filled" : "star"))
                            .font(.system(size: 32))
                            .foregroundColor(Double(star) <= rating ? .yellow : Color.popupGray4)
                            .frame(maxWidth: .infinity)
                            .contentShape(Rectangle())
                            .onTapGesture {
                                if config.enableHaptics {
                                    HapticsManager.selection()
                                }
                                withAnimation(.spring(response: 0.25)) {
                                    rating = Double(star)
                                }
                            }
                    }
                }
                .gesture(
                    DragGesture(minimumDistance: 0)
                        .onChanged { value in
                            let width = geo.size.width
                            let progress = max(0, min(1, value.location.x / width))
                            let rawRating = max(1, min(5, (progress * 4.0) + 1.0))
                            let steppedRating = (rawRating * 2).rounded() / 2
                            if steppedRating != rating {
                                rating = steppedRating
                                if config.enableHaptics {
                                    HapticsManager.selection()
                                }
                            }
                        }
                )
            }
            .frame(height: 44)

            // Submit Button
            Button(action: {
                if config.enableHaptics {
                    HapticsManager.notification(type: .success)
                }
                onRate(rating)
            }) {
                Text(config.positiveActionTitle)
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14)
                    .background(config.accentColor)
                    .cornerRadius(14)
            }

            Button(config.negativeActionTitle) {
                onDismiss()
            }
            .font(.system(size: 14))
            .foregroundColor(.secondary)
        }
        .padding(.horizontal, 24)
        .padding(.bottom, 24)
        .frame(maxWidth: .infinity)
        .background(
            RoundedRectangle(cornerRadius: 28, style: .continuous)
                .fill(config.cardBackgroundColor ?? Color.popupCardBackground)
                .shadow(color: Color.black.opacity(0.12), radius: 30, y: -5)
        )
        .padding(24)
    }
}

#Preview {
    MinimalBottomSheetPopup(config: .init()) { _ in } onDismiss: { }
}
