# ⭐️ SwiftUIRatingPopups

[![Swift](https://img.shields.io/badge/Swift-5.9%20%7C%206.0-orange.svg?style=flat)](https://swift.org)
[![Platform](https://img.shields.io/badge/Platform-iOS%2016%2B%20%7C%20macOS%2013%2B-blue.svg?style=flat)](https://developer.apple.com)
[![Swift Package Manager](https://img.shields.io/badge/SPM-compatible-brightgreen.svg?style=flat)](https://swift.org/package-manager/)
[![License](https://img.shields.io/badge/License-MIT-purple.svg)](LICENSE)

A modern, plug-and-play SwiftUI rating and review dialog library for iOS and macOS. Includes **22 production-ready, distinct popup designs**—including **7 high-conversion 5-Star Boosters** engineered with psychological triggers (social proof, goal gradient, cognitive priming, developer heart-to-heart, and negative review shields).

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
            style: .indieDeveloperStory, // Or .magneticLoveMeter, .communityGoalMilestone, etc.
            config: RatingPopupConfiguration(
                title: "Loving the app?",
                accentColor: .indigo,
                appStoreThreshold: 4,
                appStoreId: "123456789",
                developerName: "Aayush",
                communityCurrentCount: 4872,
                communityTargetCount: 5000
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
3. Select **Exact Version: 1.1.0** (or **Up to Next Major**) and click **Add Package**.
4. Link `SwiftUIRatingPopups` to your target.

### In `Package.swift`:
```swift
dependencies: [
    .package(url: "https://github.com/aayush-gandhi-ios/SwiftUIRatingPopups.git", from: "1.1.0")
]
```

---

## 🔥 7 High-Converting 5-Star Boosters (New)

| # | Style Enum | Name | Psychological Trigger & Conversion Mechanism |
|---|---|---|---|
| 16 | `.indieDeveloperStory` | **Indie Developer Note** | **Emotional Reciprocity**: Personal solo developer note with friendly avatar & heartfelt message asking for 5-star support. |
| 17 | `.magneticLoveMeter` | **Magnetic 5-Star Love Meter** | **Physics Snap**: Slider magnetically pulls and snaps to 5.0 with haptic ticks and triggers "Send 5-Star Love to App Store". |
| 18 | `.communityGoalMilestone` | **5,000 Milestone Goal** | **Goal Gradient Effect + Social Proof**: Shows progress bar (e.g. *4,872 / 5,000 reviews*) motivating user to be the milestone contributor. |
| 19 | `.featureComplimentDelight` | **Feature Gratitude Priming** | **Cognitive Priming**: Asks what feature the user loved first (*Speed, Design, Privacy*), then directly asks to mention it in a 5-star review. |
| 20 | `.perkUnlockReward` | **Celebration Perk Reward** | **Gamified Incentive**: Unlocks a celebratory VIP Gold Badge/Theme upon submitting a 5-star rating. |
| 21 | `.smartNegativeInterceptor` | **Founder Support Shield** | **Rating Shield**: 5 stars route to App Store; $<5$ stars route directly to 1-tap Founder Live Support so no negative review reaches the App Store. |
| 22 | `.superfanVIPInvite` | **Top 5% Superfan VIP Badge** | **Exclusivity Trigger**: Honors user as a top 5% active power-user and asks for their VIP review. |

---

## 🎨 Complete Catalog of 22 Popup Designs

| Category | Styles Included |
|---|---|
| **🔥 5-Star Boosters** | `.indieDeveloperStory`, `.magneticLoveMeter`, `.communityGoalMilestone`, `.featureComplimentDelight`, `.perkUnlockReward`, `.smartNegativeInterceptor`, `.superfanVIPInvite` |
| **⭐️ Classic & Stars** | `.classicStars`, `.heartPulse`, `.minimalBottomSheet` |
| **😃 Sentiment & Emoji** | `.emojiReaction`, `.thumbsQuickSentiment`, `.swipeableTinderCard` |
| **📝 Reviews & Forms** | `.smartAppStoreReview`, `.detailedReview`, `.bentoGridFeedback` |
| **📊 Metrics & NPS** | `.npsScore`, `.aspectBreakdown` |
| **✨ Modern & Gamified** | `.confettiDelight`, `.glassmorphicModern`, `.compactPillToast`, `.milestoneCelebration` |

---

## 🕹 Interactive Showcase & Demo App

To test and preview all 22 designs with real-time customization and live callback logging:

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

---

## ⚙️ Configuration Options (`RatingPopupConfiguration`)

```swift
var config = RatingPopupConfiguration()
config.title = "How was your experience?"
config.accentColor = .indigo
config.secondaryAccentColor = .purple
config.appStoreThreshold = 4       // Ratings >= 4 trigger App Store prompt
config.appStoreId = "YOUR_APP_ID"  // Direct write-review App Store link
config.developerName = "Aayush"
config.communityCurrentCount = 4872
config.communityTargetCount = 5000
config.rewardBadgeTitle = "VIP Gold Supporter"
config.enableHaptics = true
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
