import SwiftUI

/// Style 1: Classic 5-Star Alert Card with interactive star selection and spring bounce.
public struct ClassicStarsPopup: View {
    public var config: RatingPopupConfiguration
    public var onRate: (Double) -> Void
    public var onDismiss: () -> Void

    @State private var selectedRating: Int = 5
    @State private var hoverRating: Int = 0
    @State private var isSubmitting: Bool = false

    private let ratingLabels = ["", "Terrible", "Poor", "Good", "Great", "Amazing! 🌟"]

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
        VStack(spacing: 20) {
            // Header Icon
            ZStack {
                Circle()
                    .fill(config.accentColor.opacity(0.15))
                    .frame(width: 72, height: 72)
                
                Image(systemName: "star.fill")
                    .font(.system(size: 34))
                    .foregroundColor(config.accentColor)
            }
            .padding(.top, 8)

            // Titles
            VStack(spacing: 8) {
                Text(config.title)
                    .font(.system(size: 20, weight: .bold, design: .rounded))
                    .multilineTextAlignment(.center)

                Text(config.subtitle)
                    .font(.system(size: 14, weight: .regular))
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 8)
            }

            // Star Rating Bar
            HStack(spacing: 12) {
                ForEach(1...5, id: \.self) { star in
                    Image(systemName: star <= (hoverRating > 0 ? hoverRating : selectedRating) ? "star.fill" : "star")
                        .font(.system(size: 32))
                        .foregroundColor(star <= (hoverRating > 0 ? hoverRating : selectedRating) ? .yellow : Color.popupGray4)
                        .scaleEffect(selectedRating == star ? 1.25 : 1.0)
                        .animation(.spring(response: 0.3, dampingFraction: 0.5), value: selectedRating)
                        .onTapGesture {
                            if config.enableHaptics {
                                HapticsManager.selection()
                            }
                            selectedRating = star
                        }
                }
            }
            .padding(.vertical, 4)

            // Rating descriptive label
            if selectedRating > 0 {
                Text(ratingLabels[selectedRating])
                    .font(.system(size: 14, weight: .semibold, design: .rounded))
                    .foregroundColor(config.accentColor)
                    .transition(.opacity.combined(with: .scale))
            } else {
                Text("Tap a star to rate")
                    .font(.system(size: 13))
                    .foregroundColor(.secondary)
            }

            // Action Buttons
            VStack(spacing: 10) {
                Button(action: {
                    guard selectedRating > 0 else { return }
                    if config.enableHaptics {
                        HapticsManager.notification(type: .success)
                    }
                    isSubmitting = true
                    onRate(Double(selectedRating))
                }) {
                    Text(config.positiveActionTitle)
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 14)
                        .background(
                            selectedRating > 0
                            ? AnyView(LinearGradient(colors: [config.accentColor, config.secondaryAccentColor], startPoint: .leading, endPoint: .trailing))
                            : AnyView(Color.gray.opacity(0.3))
                        )
                        .cornerRadius(14)
                }
                .disabled(selectedRating == 0)

                Button(action: {
                    onDismiss()
                }) {
                    Text(config.negativeActionTitle)
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(.secondary)
                        .padding(.vertical, 6)
                }
            }
            .padding(.top, 8)
        }
        .padding(24)
        .frame(maxWidth: 340)
        .background(
            RoundedRectangle(cornerRadius: config.cornerRadius, style: .continuous)
                .fill(config.cardBackgroundColor ?? Color.popupCardBackground)
                .shadow(color: Color.black.opacity(0.15), radius: 24, x: 0, y: 12)
        )
    }
}

#Preview { ClassicStarsPopup(config: .init()) { _ in } onDismiss: { } }
