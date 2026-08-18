import SwiftUI
#if os(iOS)
import StoreKit
#endif

/// Style 17: Magnetic 5-Star Love Meter Slider.
/// Physics-based slider that magnetically accelerates and snaps into 5 stars with haptics & confetti.
public struct MagneticLoveMeterPopup: View {
    public var config: RatingPopupConfiguration
    public var onRate: (Double) -> Void
    public var onDismiss: () -> Void

    @State private var sliderValue: Double = 4.2
    @State private var isSnappedToFive: Bool = false
    @State private var showConfetti: Bool = false

    public init(
        config: RatingPopupConfiguration = .default,
        onRate: @escaping (Double) -> Void,
        onDismiss: @escaping () -> Void
    ) {
        self.config = config
        self.onRate = onRate
        self.onDismiss = onDismiss
    }

    private var moodHeadline: (text: String, emoji: String, color: Color) {
        if sliderValue >= 4.8 {
            return ("MAXIMUM LOVE! 💖🌟🚀", "🤩", .pink)
        } else if sliderValue >= 3.8 {
            return ("Awesome Experience! ✨", "😊", .indigo)
        } else if sliderValue >= 2.5 {
            return ("It's Pretty Good 👍", "🙂", .orange)
        } else {
            return ("Needs Improvement 💬", "🙁", .red)
        }
    }

    public var body: some View {
        ZStack {
            VStack(spacing: 20) {
                // Header Animated Mood Emoji
                ZStack {
                    Circle()
                        .fill(moodHeadline.color.opacity(0.15))
                        .frame(width: 78, height: 78)

                    Text(moodHeadline.emoji)
                        .font(.system(size: 42))
                        .scaleEffect(isSnappedToFive ? 1.25 : 1.0)
                        .animation(.spring(response: 0.3, dampingFraction: 0.5), value: isSnappedToFive)
                }
                .padding(.top, 4)

                VStack(spacing: 6) {
                    Text(moodHeadline.text)
                        .font(.system(size: 19, weight: .bold, design: .rounded))
                        .foregroundColor(moodHeadline.color)
                        .multilineTextAlignment(.center)
                        .animation(.easeInOut(duration: 0.2), value: moodHeadline.text)

                    Text("Drag the love meter to rate your experience")
                        .font(.system(size: 13))
                        .foregroundColor(.secondary)
                }

                // Interactive Magnetic Slider Bar
                VStack(spacing: 8) {
                    HStack {
                        Text("1.0 💔")
                            .font(.system(size: 12, weight: .semibold))
                            .foregroundColor(.secondary)
                        Spacer()
                        Text(String(format: "%.1f ⭐️", sliderValue))
                            .font(.system(size: 16, weight: .heavy, design: .rounded))
                            .foregroundColor(moodHeadline.color)
                        Spacer()
                        Text("5.0 💖")
                            .font(.system(size: 12, weight: .semibold))
                            .foregroundColor(.pink)
                    }

                    // Custom Slider Track
                    GeometryReader { geo in
                        ZStack(alignment: .leading) {
                            // Background Track
                            Capsule()
                                .fill(Color.popupSecondaryBackground)
                                .frame(height: 16)

                            // Progress Fill
                            Capsule()
                                .fill(
                                    LinearGradient(
                                        colors: [config.accentColor, moodHeadline.color],
                                        startPoint: .leading,
                                        endPoint: .trailing
                                    )
                                )
                                .frame(width: max(16, CGFloat((sliderValue - 1.0) / 4.0) * geo.size.width), height: 16)

                            // Thumb Knob
                            Circle()
                                .fill(Color.white)
                                .frame(width: 32, height: 32)
                                .shadow(color: Color.black.opacity(0.2), radius: 6, y: 2)
                                .overlay(
                                    Circle()
                                        .stroke(moodHeadline.color, lineWidth: 3)
                                )
                                .offset(x: max(0, min(geo.size.width - 32, CGFloat((sliderValue - 1.0) / 4.0) * (geo.size.width - 32))))
                        }
                        .gesture(
                            DragGesture(minimumDistance: 0)
                                .onChanged { value in
                                    let progress = max(0, min(1, value.location.x / geo.size.width))
                                    var val = 1.0 + Double(progress) * 4.0

                                    // Magnetic Snap to 5.0 when above 4.5
                                    if val >= 4.45 {
                                        val = 5.0
                                        if !isSnappedToFive {
                                            isSnappedToFive = true
                                            showConfetti = true
                                            if config.enableHaptics {
                                                HapticsManager.notification(type: .success)
                                            }
                                        }
                                    } else {
                                        isSnappedToFive = false
                                        if config.enableHaptics {
                                            HapticsManager.selection()
                                        }
                                    }
                                    sliderValue = val
                                }
                        )
                    }
                    .frame(height: 34)
                }
                .padding(.horizontal, 8)

                // CTA Button
                VStack(spacing: 8) {
                    Button(action: {
                        if config.enableHaptics {
                            HapticsManager.notification(type: .success)
                        }
                        if sliderValue >= Double(config.appStoreThreshold) {
                            redirectToAppStore()
                        }
                        onRate(sliderValue)
                    }) {
                        HStack(spacing: 6) {
                            if sliderValue >= 4.8 {
                                Image(systemName: "sparkles")
                                Text("Send 5-Star Love to App Store 🌟")
                            } else {
                                Text("Submit Rating")
                            }
                        }
                        .font(.system(size: 15, weight: .bold))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 14)
                        .background(
                            LinearGradient(
                                colors: sliderValue >= 4.8 ? [Color.pink, Color.purple, Color.indigo] : [config.accentColor, config.secondaryAccentColor],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .cornerRadius(16)
                        .shadow(color: moodHeadline.color.opacity(0.35), radius: 10, y: 5)
                    }

                    Button("Close") {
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
                    .shadow(color: moodHeadline.color.opacity(0.16), radius: 26, x: 0, y: 12)
            )

            if showConfetti {
                ConfettiView(count: 50)
            }
        }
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
