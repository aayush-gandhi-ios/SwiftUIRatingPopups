# ⭐️ SwiftUIRatingPopups

<p align="center">
  <img src="docs/images/banner.png" alt="SwiftUIRatingPopups Banner" width="100%" />
</p>

<p align="center">
  <a href="https://swift.org"><img src="https://img.shields.io/badge/Swift-5.9%20%7C%206.0-orange.svg?style=flat" alt="Swift" /></a>
  <a href="https://developer.apple.com"><img src="https://img.shields.io/badge/Platform-iOS%2016%2B%20%7C%20macOS%2013%2B-blue.svg?style=flat" alt="Platform" /></a>
  <a href="https://swift.org/package-manager/"><img src="https://img.shields.io/badge/SPM-compatible-brightgreen.svg?style=flat" alt="SPM" /></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/License-MIT-purple.svg" alt="License" /></a>
</p>

A modern, plug-and-play SwiftUI rating and review dialog library for iOS and macOS. Includes **30 production-ready popup designs**—featuring **15 high-conversion 5-Star Boosters** engineered with psychological conversion triggers (habit streaks, developer reciprocity, ROI value demonstration, variable mystery rewards, social proof, and negative review shields).

---

## 📸 UI Previews & Visual Showcase

### 🔥 5-Star Conversion Boosters
<p align="center">
  <img src="docs/images/5star_boosters.png" alt="5-Star Booster Popups Preview" width="90%" />
</p>

### 🎨 Styles Variety (Emoji Mood, Bento Grid, Glassmorphic & Reviews)
<p align="center">
  <img src="docs/images/styles_variety.png" alt="Rating Popups Variety Preview" width="90%" />
</p>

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
            style: .streakFlameCelebration, // Or .indieDeveloperStory, .timeSavedROI, .mysteryDelightChest, etc.
            config: RatingPopupConfiguration(
                title: "Loving the app?",
                accentColor: .orange,
                appStoreThreshold: 4,
                appStoreId: "123456789",
                streakDaysCount: 7,
                hoursSavedCount: 4.5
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
3. Select **Exact Version: 1.2.0** (or **Up to Next Major**) and click **Add Package**.
4. Link `SwiftUIRatingPopups` to your target.

### In `Package.swift`:
```swift
dependencies: [
    .package(url: "https://github.com/aayush-gandhi-ios/SwiftUIRatingPopups.git", from: "1.2.0")
]
```

---

## 🔥 15 High-Converting 5-Star Boosters

| # | Style Enum | Name | Psychological Trigger & Conversion Mechanism |
|---|---|---|---|
| 1 | `.streakFlameCelebration` | **Streak Flame Celebration 🔥** | **Habit Loop / Loss Aversion**: Celebrates active streak milestone (e.g. *7-Day Streak*) to convert pride into 5 stars. |
| 2 | `.timeSavedROI` | **Value & Time Saved ROI ⏱️** | **Value Demonstration**: Shows concrete hours saved and tasks crushed before prompting for 5 stars. |
| 3 | `.hallOfFameBacker` | **Reviewer Hall of Fame 🏆** | **Social Prestige**: Offers permanent spot on in-app Founding Supporters wall and release credits. |
| 4 | `.mysteryDelightChest` | **Mystery Surprise Chest 🎁** | **Variable Reward**: Shaking interactive chest that unlocks VIP supporter status on 5-star rating. |
| 5 | `.davidVsGoliathIndie` | **Indie vs Big Tech Shield 🛡️** | **Underdog Effect**: Asks user to champion indie software against corporate ad-monopolies. |
| 6 | `.socialProofWall` | **Social Proof Testimonials 🌟** | **Herd Behavior**: Displays real glowing 5-star quotes from other users to trigger copycat reviews. |
| 7 | `.roadmapVoteTicket` | **Roadmap Priority Vote 🗳️** | **Co-Creation**: Lets user cast their official vote for the next feature by leaving a 5-star review. |
| 8 | `.coffeeTipHighFive` | **Virtual Coffee High-Five ☕️** | **Virtual Tip Jar**: Asks for a FREE 5-star review as the ultimate tip for a hardworking team. |
| 9 | `.indieDeveloperStory` | **Indie Developer Note** | **Emotional Reciprocity**: Personal solo developer note with friendly avatar & heartfelt message asking for 5-star support. |
| 10 | `.magneticLoveMeter` | **Magnetic Love Meter** | **Physics Snap**: Slider magnetically pulls and snaps to 5.0 with haptic ticks and triggers *"Send 5-Star Love to App Store"*. |
| 11 | `.communityGoalMilestone` | **5,000 Milestone Goal** | **Goal Gradient + Social Proof**: Shows progress bar (e.g. *4,872 / 5,000 reviews*) motivating user to be the milestone contributor. |
| 12 | `.featureComplimentDelight` | **Feature Gratitude Priming** | **Cognitive Priming**: Asks what feature the user loved first (*Speed, Design, Privacy*), then converts into a 5-star review. |
| 13 | `.perkUnlockReward` | **Celebration Perk Reward** | **Gamified Incentive**: Unlocks an exclusive Gold VIP Badge/Theme pack upon submitting a 5-star rating. |
| 14 | `.smartNegativeInterceptor` | **Founder Support Shield** | **Rating Shield**: 5 stars open App Store; $<5$ stars open direct 1-tap Founder Live Support to protect App Store rating. |
| 15 | `.superfanVIPInvite` | **Top 5% Superfan VIP** | **Exclusivity Trigger**: Honors user as a top 5% active power-user and asks for their VIP review. |

---

## 🎨 Complete Catalog of 30 Popup Designs

| Category | Styles Included |
|---|---|
| **🔥 5-Star Boosters (15)** | `.indieDeveloperStory`, `.magneticLoveMeter`, `.communityGoalMilestone`, `.featureComplimentDelight`, `.perkUnlockReward`, `.smartNegativeInterceptor`, `.superfanVIPInvite`, `.streakFlameCelebration`, `.timeSavedROI`, `.hallOfFameBacker`, `.mysteryDelightChest`, `.davidVsGoliathIndie`, `.socialProofWall`, `.roadmapVoteTicket`, `.coffeeTipHighFive` |
| **⭐️ Classic & Stars (3)** | `.classicStars`, `.heartPulse`, `.minimalBottomSheet` |
| **😃 Sentiment & Emoji (3)** | `.emojiReaction`, `.thumbsQuickSentiment`, `.swipeableTinderCard` |
| **📝 Reviews & Forms (3)** | `.smartAppStoreReview`, `.detailedReview`, `.bentoGridFeedback` |
| **📊 Metrics & NPS (2)** | `.npsScore`, `.aspectBreakdown` |
| **✨ Modern & Gamified (4)** | `.confettiDelight`, `.glassmorphicModern`, `.compactPillToast`, `.milestoneCelebration` |

---

## 🕹 Interactive Showcase & Demo App

To test and preview all 30 designs with live customization and callback console:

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

## 📱 Requirements
- **iOS 16.0+** / **macOS 13.0+**
- **Xcode 15.0+**
- **Swift 5.9+ / 6.0**
- Zero external dependencies

---

## 📄 License
This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.
