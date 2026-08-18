import SwiftUI
#if os(iOS)
import StoreKit
#endif

/// Style 16: Indie Developer Story Popup.
/// Uses personal founder connection & emotional reciprocity to achieve maximum 5-star conversion.
public struct IndieDeveloperStoryPopup: View {
    public var config: RatingPopupConfiguration
    public var onRate: (Double) -> Void
    public var onDismiss: () -> Void

    @State private var selectedRating: Int = 5
    @State private var isSubmitting: Bool = false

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
            // Founder Memoji Avatar Box
            ZStack(alignment: .bottomTrailing) {
                ZStack {
                    Circle()
                        .fill(
                            LinearGradient(
                                colors: [config.accentColor.opacity(0.25), config.secondaryAccentColor.opacity(0.2)],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .frame(width: 76, height: 76)

                    Image(systemName: "person.crop.circle.fill")
                        .font(.system(size: 52))
                        .foregroundStyle(
                            LinearGradient(colors: [config.accentColor, config.secondaryAccentColor], startPoint: .topLeading, endPoint: .bottomTrailing)
                        )
                }

                // Small waving hand badge
                Text("👋")
                    .font(.system(size: 22))
                    .offset(x: 4, y: 4)
            }
            .padding(.top, 4)

            // Dev Title & Role
            VStack(spacing: 4) {
                HStack(spacing: 6) {
                    Text(config.developerName)
                        .font(.system(size: 19, weight: .bold, design: .rounded))

                    Text("•")
                        .foregroundColor(.secondary)

                    Text(config.developerRole)
                        .font(.system(size: 12, weight: .semibold))
                        .padding(.horizontal, 8)
                        .padding(.vertical, 3)
                        .background(config.accentColor.opacity(0.12))
                        .foregroundColor(config.accentColor)
                        .cornerRadius(8)
                }

                Text(config.developerMessage)
                    .font(.system(size: 13, weight: .regular))
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
                    .lineSpacing(2)
                    .padding(.horizontal, 4)
                    .padding(.top, 4)
            }

            // 5 Stars selector
            HStack(spacing: 10) {
                ForEach(1...5, id: \.self) { star in
                    Image(systemName: star <= selectedRating ? "star.fill" : "star")
                        .font(.system(size: 28))
                        .foregroundColor(star <= selectedRating ? .yellow : Color.popupGray4)
                        .scaleEffect(selectedRating == star ? 1.25 : 1.0)
                        .onTapGesture {
                            if config.enableHaptics {
                                HapticsManager.selection()
                            }
                            withAnimation(.spring(response: 0.3)) {
                                selectedRating = star
                            }
                        }
                }
            }
            .padding(.vertical, 4)

            // CTA Buttons
            VStack(spacing: 10) {
                Button(action: {
                    if config.enableHaptics {
                        HapticsManager.notification(type: .success)
                    }
                    redirectToAppStore()
                    onRate(Double(selectedRating))
                }) {
                    HStack(spacing: 8) {
                        Image(systemName: "heart.fill")
                            .font(.system(size: 14))
                        Text(selectedRating == 5 ? "⭐️ Support with 5 Stars" : "Rate \(selectedRating) Stars")
                            .font(.system(size: 16, weight: .bold))
                    }
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14)
                    .background(
                        LinearGradient(
                            colors: [config.accentColor, config.secondaryAccentColor],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .cornerRadius(16)
                    .shadow(color: config.accentColor.opacity(0.4), radius: 10, y: 5)
                }

                Button(action: onDismiss) {
                    Text("Maybe Next Time")
                        .font(.system(size: 13))
                        .foregroundColor(.secondary)
                }
            }
        }
        .padding(24)
        .frame(maxWidth: 350)
        .background(
            RoundedRectangle(cornerRadius: config.cornerRadius, style: .continuous)
                .fill(config.cardBackgroundColor ?? Color.popupCardBackground)
                .shadow(color: Color.black.opacity(0.15), radius: 26, x: 0, y: 12)
        )
    }

    private func redirectToAppStore() {
        #if os(iOS)
        if let appId = config.appStoreId, let url = URL(string: "https://apps.apple.com/app/id\(appId)?action=write-review") {
            UIApplication.shared.open(url)
        } else if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene {
            SKStoreReviewController.requestReview(in: windowScene)
        }
        #endif
    }
}
