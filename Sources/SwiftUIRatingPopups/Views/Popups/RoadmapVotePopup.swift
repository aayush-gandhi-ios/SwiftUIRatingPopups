import SwiftUI
#if os(iOS)
import StoreKit
#endif

/// Style 29: Roadmap Feature Voting Ticket Popup.
/// Uses the Co-Creation & Psychological Ownership trigger to convert feature requests into 5-star reviews.
public struct RoadmapVotePopup: View {
    public var config: RatingPopupConfiguration
    public var onVoteSubmitted: (Double, String) -> Void
    public var onDismiss: () -> Void

    @State private var selectedFeatureIndex: Int = 0

    private var features: [String] {
        config.roadmapFeatures.isEmpty
        ? ["🤖 AI Smart Auto-Sort", "🎨 Custom App Themes", "⌚️ Apple Watch Widget", "⚡️ Offline Fast Sync"]
        : config.roadmapFeatures
    }

    public init(
        config: RatingPopupConfiguration = .default,
        onVoteSubmitted: @escaping (Double, String) -> Void,
        onDismiss: @escaping () -> Void
    ) {
        self.config = config
        self.onVoteSubmitted = onVoteSubmitted
        self.onDismiss = onDismiss
    }

    public var body: some View {
        VStack(spacing: 18) {
            // Header
            VStack(spacing: 6) {
                Text("Vote For Next Feature 🗳️")
                    .font(.system(size: 20, weight: .bold, design: .rounded))
                    .multilineTextAlignment(.center)

                Text("Help decide what our developers build next! Your 5-star review officially counts your vote.")
                    .font(.system(size: 13))
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 4)
            }

            // Feature Vote Options
            VStack(spacing: 8) {
                ForEach(features.indices, id: \.self) { idx in
                    let isSelected = selectedFeatureIndex == idx
                    Button(action: {
                        if config.enableHaptics {
                            HapticsManager.selection()
                        }
                        withAnimation(.spring(response: 0.25)) {
                            selectedFeatureIndex = idx
                        }
                    }) {
                        HStack {
                            Text(features[idx])
                                .font(.system(size: 13, weight: isSelected ? .bold : .medium))
                                .foregroundColor(isSelected ? config.accentColor : .primary)

                            Spacer()

                            Image(systemName: isSelected ? "checkmark.circle.fill" : "circle")
                                .foregroundColor(isSelected ? config.accentColor : Color.popupGray4)
                                .font(.system(size: 18))
                        }
                        .padding(12)
                        .background(isSelected ? config.accentColor.opacity(0.12) : Color.popupSecondaryBackground)
                        .cornerRadius(12)
                        .overlay(
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(isSelected ? config.accentColor : Color.clear, lineWidth: 1.5)
                        )
                    }
                    .buttonStyle(.plain)
                }
            }

            // Action Buttons
            VStack(spacing: 10) {
                Button(action: {
                    if config.enableHaptics {
                        HapticsManager.notification(type: .success)
                    }
                    redirectToAppStore()
                    onVoteSubmitted(5.0, features[selectedFeatureIndex])
                }) {
                    HStack(spacing: 6) {
                        Image(systemName: "star.fill")
                        Text("⭐️ Submit Vote & Rate 5 Stars")
                    }
                    .font(.system(size: 15, weight: .bold))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14)
                    .background(config.accentColor)
                    .cornerRadius(16)
                    .shadow(color: config.accentColor.opacity(0.35), radius: 10, y: 5)
                }

                Button("Skip") {
                    onDismiss()
                }
                .font(.system(size: 13))
                .foregroundColor(.secondary)
            }
        }
        .padding(22)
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
