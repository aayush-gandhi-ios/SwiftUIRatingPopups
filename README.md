# ⭐️ SwiftUIRatingPopups

[![Swift](https://img.shields.io/badge/Swift-5.9%20%7C%206.0-orange.svg?style=flat)](https://swift.org)
[![Platform](https://img.shields.io/badge/Platform-iOS%2016%2B%20%7C%20macOS%2013%2B-blue.svg?style=flat)](https://developer.apple.com)
[![Swift Package Manager](https://img.shields.io/badge/SPM-compatible-brightgreen.svg?style=flat)](https://swift.org/package-manager/)
[![License](https://img.shields.io/badge/License-MIT-purple.svg)](LICENSE)

A modern, plug-and-play SwiftUI rating and review dialog library for iOS and macOS. Includes **15 production-ready, distinct popup designs** with rich spring animations, physical tactile haptics, smart two-step App Store review conversion, custom review forms, and an interactive showcase demo app.

---

## 🚀 Quick Start (Plug & Play in 3 Lines)

Present any rating or review popup anywhere in your SwiftUI hierarchy using the `.ratingPopup(...)` view modifier:

```swift
import SwiftUI
import SwiftUIRatingPopups

struct ContentView: View {
    @State private var showRating = false

    var body: some View {
        Button("Rate App") {
            showRating = true
        }
        .ratingPopup(
            isPresented: $showRating,
            style: .smartAppStoreReview,
            config: RatingPopupConfiguration(
                title: "Loving the app?",
                accentColor: .indigo,
                appStoreThreshold: 4,
                appStoreId: "123456789"
            ),
            onRate: { rating in
                print("User rated: \(rating) stars")
            },
            onReviewSubmitted: { result in
                print("Feedback: \(result.formattedSummary)")
            }
        )
    }
}
```

---

## 📦 Installation via Swift Package Manager (SPM)

### In Xcode:
1. Select **File > Add Package Dependencies...**
2. In the search bar at the top right, paste the repository URL:
   ```text
   https://github.com/aayush-gandhi-ios/SwiftUIRatingPopups.git
   ```
3. Select **Exact Version** or **Up to Next Major** and click **Add Package**.
4. Link `SwiftUIRatingPopups` to your target.

### In `Package.swift`:
```swift
dependencies: [
    .package(url: "https://github.com/aayush-gandhi-ios/SwiftUIRatingPopups.git", from: "1.0.0")
]
```

---

## 🎨 15 Distinct Popup Designs

| # | Style Enum | Name | Description & Highlights |
|---|---|---|---|
| 1 | `.classicStars` | **Classic 5-Star Alert** | Apple-style modal card with spring feedback, hover/tap stars, and action buttons. |
| 2 | `.emojiReaction` | **Emoji Mood Reaction** | 5 expressive animated mood emojis (`😡 🙁 😐 😊 🤩`) with bounce physics and adaptive feedback field. |
| 3 | `.heartPulse` | **Heart Pulse Meter** | Rhythmic heartbeat pulse meter (1-5 hearts) with glowing pink hues. |
| 4 | `.smartAppStoreReview` | **Smart App Store Router** | Two-step conversion: Ratings $\ge 4\star$ prompt App Store review; $\le 3\star$ route to private feedback form. |
| 5 | `.minimalBottomSheet` | **Minimalist Bottom Sheet** | Apple half-sheet drawer with fluid continuous drag-to-rate star track. |
| 6 | `.detailedReview` | **Detailed Review & Tags** | Star rating + multi-select tag chips + multiline `TextEditor` comment box. |
| 7 | `.npsScore` | **NPS 0-10 Score Slider** | Net Promoter Score with Detractor (0-6), Passive (7-8), and Promoter (9-10) classifications. |
| 8 | `.confettiDelight` | **Confetti Celebration** | Gamified celebration triggering real-time particle confetti explosions on high ratings. |
| 9 | `.thumbsQuickSentiment` | **Thumbs Quick Sentiment** | Fast binary feedback (*Loved it* 👍 / *Needs work* 👎) + adaptive reason chips. |
| 10 | `.glassmorphicModern` | **Glassmorphic Neon Card** | Frosted glass material with glowing stars and ambient neon gradients. |
| 11 | `.compactPillToast` | **Compact Floating Toast** | Non-blocking floating pill banner for quick inline micro-ratings. |
| 12 | `.aspectBreakdown` | **Aspect Breakdown Rating** | Multi-criteria scoring (UI, Speed, Support, Features) with live average score calculation. |
| 13 | `.swipeableTinderCard` | **Swipeable Sentiment Card** | Gesture-driven card you swipe right for love or left for critique. |
| 14 | `.milestoneCelebration` | **Milestone Achievement** | Celebrates milestones (*"10th Workout Completed! 🏆"*) with review prompt. |
| 15 | `.bentoGridFeedback` | **Bento Grid Feedback Hub** | Modern iOS Bento box layout combining stars, mood emojis, tag pills, and note input. |

---

## 🕹 Interactive Showcase & Demo App

To test and preview all 15 designs with real-time customization and live callback logging:

```swift
import SwiftUI
import SwiftUIRatingPopups

@main
struct RatingApp: App {
    var body: some Scene {
        WindowGroup {
            RatingPopupsDemoView()
        }
    }
}
```

The Demo features:
1. **Catalog Screen**: Browse all 15 popups categorized by style with one-tap live triggers.
2. **Playground**: Adjust titles, subtitles, color schemes, and haptic options in real time.
3. **Code Generator**: Automatically generates copy-pasteable Swift integration code for any selected design.
4. **Live Event Console**: Inspect rating logs, review text, and callback payloads as you interact.

---

## ⚙️ Configuration Options (`RatingPopupConfiguration`)

Customize every aspect of the popups:

```swift
var config = RatingPopupConfiguration()
config.title = "How was your ride?"
config.subtitle = "Your feedback makes our community better."
config.accentColor = .indigo
config.secondaryAccentColor = .purple
config.cornerRadius = 24
config.appStoreThreshold = 4       // Ratings >= 4 trigger App Store prompt
config.appStoreId = "YOUR_APP_ID"  // Direct write-review App Store link
config.enableHaptics = true        // Physical tactile feedback
config.availableTags = ["⚡️ Fast", "🎨 Clean UI", "💡 Feature Idea", "🐛 Bug"]
config.aspectCategories = ["Design", "Speed", "Features", "Reliability"]
config.milestoneTitle = "Level 10 Achieved! 🎉"
config.milestoneIcon = "trophy.fill"
```

---

## 📱 Requirements
- **iOS 16.0+** / **macOS 13.0+**
- **Xcode 15.0+**
- **Swift 5.9+ / 6.0**
- Zero third-party dependencies

---

## 📄 License
This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.
