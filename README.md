# ⭐️ SwiftUIRatingPopups: 30+ SwiftUI Rating & Review Popups for iOS & macOS

<p align="center">
  <a href="https://swift.org"><img src="https://img.shields.io/badge/Swift-5.9%20%7C%206.0-orange.svg?style=flat" alt="Swift" /></a>
  <a href="https://developer.apple.com"><img src="https://img.shields.io/badge/Platform-iOS%2016%2B%20%7C%20macOS%2013%2B-blue.svg?style=flat" alt="Platform" /></a>
  <a href="https://swift.org/package-manager/"><img src="https://img.shields.io/badge/SPM-compatible-brightgreen.svg?style=flat" alt="SPM" /></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/License-MIT-purple.svg" alt="License" /></a>
</p>

**SwiftUIRatingPopups** is a comprehensive, production-ready library to present customizable in-app rating dialogs, review prompts, and customer feedback modals in **SwiftUI**. 

Designed for indie developers and iOS teams to increase App Store ratings with **30 distinct popup designs**—including **15 high-converting 5-Star Boosters** engineered with proven psychological triggers (habit streaks, developer reciprocity, ROI value demonstration, variable mystery rewards, and negative review shields).

---

## 🌟 Why Use SwiftUIRatingPopups?

- ⚡️ **Plug & Play**: Show any custom rating popup with just `.ratingPopup(isPresented: $showRating, style: .streakFlameCelebration)`
- 🔥 **15 5-Star Boosters**: Boost App Store 5-star conversion using psychological triggers (social proof, goal gradient, habit loops).
- 🛡️ **Rating Shield**: Automatically redirect negative feedback (< 4 stars) to internal support to protect your App Store reputation.
- 📱 **Zero Dependencies**: Pure SwiftUI & StoreKit built for iOS 16+ and macOS 13+.
- 🎨 **Deep Customization**: Adjust colors, haptics, thresholds, tags, and animations with `RatingPopupConfiguration`.

---

## 📸 Screenshots & Visual Gallery

### 🔥 1. 5-Star Conversion Boosters

<table>
  <tr>
    <td align="center" width="33%">
      <img src="docs/screenshots/31_streak_flame_celebration.png" width="220" /><br />
      <b>Streak Flame Celebration 🔥</b><br />
      <code>.streakFlameCelebration</code>
    </td>
    <td align="center" width="33%">
      <img src="docs/screenshots/22_indie_developer_note.png" width="220" /><br />
      <b>Indie Developer Note 👨‍💻</b><br />
      <code>.indieDeveloperStory</code>
    </td>
    <td align="center" width="33%">
      <img src="docs/screenshots/25_community_5k_goal.png" width="220" /><br />
      <b>5,000 Milestone Goal 🎯</b><br />
      <code>.communityGoalMilestone</code>
    </td>
  </tr>
  <tr>
    <td align="center" width="33%">
      <img src="docs/screenshots/24_magnetic_love_meter_max.png" width="220" /><br />
      <b>Magnetic Love Meter 💖</b><br />
      <code>.magneticLoveMeter</code>
    </td>
    <td align="center" width="33%">
      <img src="docs/screenshots/32_time_saved_roi.png" width="220" /><br />
      <b>Time Saved ROI Impact ⏱️</b><br />
      <code>.timeSavedROI</code>
    </td>
    <td align="center" width="33%">
      <img src="docs/screenshots/33_hall_of_fame_backer.png" width="220" /><br />
      <b>Reviewer Hall of Fame 🏆</b><br />
      <code>.hallOfFameBacker</code>
    </td>
  </tr>
  <tr>
    <td align="center" width="33%">
      <img src="docs/screenshots/35_mystery_chest_opened.png" width="220" /><br />
      <b>Mystery Surprise Chest 🎁</b><br />
      <code>.mysteryDelightChest</code>
    </td>
    <td align="center" width="33%">
      <img src="docs/screenshots/36_indie_vs_big_tech.png" width="220" /><br />
      <b>Indie vs Big Tech Shield 🛡️</b><br />
      <code>.davidVsGoliathIndie</code>
    </td>
    <td align="center" width="33%">
      <img src="docs/screenshots/37_social_proof_testimonials.png" width="220" /><br />
      <b>Social Proof Testimonials 🌟</b><br />
      <code>.socialProofWall</code>
    </td>
  </tr>
  <tr>
    <td align="center" width="33%">
      <img src="docs/screenshots/38_roadmap_feature_vote.png" width="220" /><br />
      <b>Roadmap Feature Vote 🗳️</b><br />
      <code>.roadmapVoteTicket</code>
    </td>
    <td align="center" width="33%">
      <img src="docs/screenshots/39_virtual_coffee_tip.png" width="220" /><br />
      <b>Virtual Coffee Tip Jar ☕️</b><br />
      <code>.coffeeTipHighFive</code>
    </td>
    <td align="center" width="33%">
      <img src="docs/screenshots/30_superfan_vip_badge.png" width="220" /><br />
      <b>Top 5% Superfan VIP 🎖️</b><br />
      <code>.superfanVIPInvite</code>
    </td>
  </tr>
  <tr>
    <td align="center" width="33%">
      <img src="docs/screenshots/26_feature_gratitude_priming.png" width="220" /><br />
      <b>Feature Gratitude Priming ✨</b><br />
      <code>.featureComplimentDelight</code>
    </td>
    <td align="center" width="33%">
      <img src="docs/screenshots/28_perk_unlock_reward.png" width="220" /><br />
      <b>Celebration Perk Reward 👑</b><br />
      <code>.perkUnlockReward</code>
    </td>
    <td align="center" width="33%">
      <img src="docs/screenshots/29_founder_support_shield.png" width="220" /><br />
      <b>Founder Support Shield 🛡️</b><br />
      <code>.smartNegativeInterceptor</code>
    </td>
  </tr>
</table>

---

### ⭐️ 2. Classic & Sentiment Popups

<table>
  <tr>
    <td align="center" width="33%">
      <img src="docs/screenshots/03_classic_5star_alert.png" width="220" /><br />
      <b>Classic 5-Star Alert ⭐️</b><br />
      <code>.classicStars</code>
    </td>
    <td align="center" width="33%">
      <img src="docs/screenshots/02_heart_pulse_meter.png" width="220" /><br />
      <b>Heart Pulse Meter ❤️</b><br />
      <code>.heartPulse</code>
    </td>
    <td align="center" width="33%">
      <img src="docs/screenshots/01_minimal_bottom_sheet.png" width="220" /><br />
      <b>Minimalist Bottom Sheet 📱</b><br />
      <code>.minimalBottomSheet</code>
    </td>
  </tr>
  <tr>
    <td align="center" width="33%">
      <img src="docs/screenshots/04_emoji_mood_reaction.png" width="220" /><br />
      <b>Emoji Mood Reaction 😃</b><br />
      <code>.emojiReaction</code>
    </td>
    <td align="center" width="33%">
      <img src="docs/screenshots/06_thumbs_quick_sentiment.png" width="220" /><br />
      <b>Thumbs Quick Sentiment 👍</b><br />
      <code>.thumbsQuickSentiment</code>
    </td>
    <td align="center" width="33%">
      <img src="docs/screenshots/09_swipeable_sentiment_card.png" width="220" /><br />
      <b>Swipeable Sentiment Card 🃏</b><br />
      <code>.swipeableTinderCard</code>
    </td>
  </tr>
</table>

---

### 📝 3. Reviews, Bento Grid & Metrics

<table>
  <tr>
    <td align="center" width="33%">
      <img src="docs/screenshots/10_detailed_review_tags.png" width="220" /><br />
      <b>Detailed Review & Tags 🏷️</b><br />
      <code>.detailedReview</code>
    </td>
    <td align="center" width="33%">
      <img src="docs/screenshots/11_bento_grid_feedback.png" width="220" /><br />
      <b>Bento Grid Feedback Hub 🍱</b><br />
      <code>.bentoGridFeedback</code>
    </td>
    <td align="center" width="33%">
      <img src="docs/screenshots/13_nps_score_promoter.png" width="220" /><br />
      <b>NPS 0-10 Score Slider 📊</b><br />
      <code>.npsScore</code>
    </td>
  </tr>
  <tr>
    <td align="center" width="33%">
      <img src="docs/screenshots/15_aspect_breakdown_rating.png" width="220" /><br />
      <b>Aspect Breakdown Rating 📈</b><br />
      <code>.aspectBreakdown</code>
    </td>
    <td align="center" width="33%">
      <img src="docs/screenshots/18_glassmorphic_neon.png" width="220" /><br />
      <b>Glassmorphic Neon Card 🔮</b><br />
      <code>.glassmorphicModern</code>
    </td>
    <td align="center" width="33%">
      <img src="docs/screenshots/17_confetti_delight.png" width="220" /><br />
      <b>Confetti Delight Modal 🎉</b><br />
      <code>.confettiDelight</code>
    </td>
  </tr>
  <tr>
    <td align="center" width="33%">
      <img src="docs/screenshots/19_compact_pill_toast.png" width="220" /><br />
      <b>Compact Floating Toast 💊</b><br />
      <code>.compactPillToast</code>
    </td>
    <td align="center" width="33%">
      <img src="docs/screenshots/21_milestone_achievement.png" width="220" /><br />
      <b>Milestone Achievement 🏅</b><br />
      <code>.milestoneCelebration</code>
    </td>
    <td align="center" width="33%">
      <img src="docs/screenshots/07_thumbs_negative_reasons.png" width="220" /><br />
      <b>Adaptive Reason Chips 💡</b><br />
      <code>.thumbsQuickSentiment</code>
    </td>
  </tr>
</table>

---

## 🚀 Quick Start: How to Show a Rating Popup in SwiftUI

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
                appStoreId: "YOUR_APP_ID",
                streakDaysCount: 7,
                hoursSavedCount: 4.5
            ),
            onRate: { rating in
                print("User rated: \(rating) stars")
            },
            onReviewSubmitted: { result in
                print("Feedback summary: \(result.formattedSummary)")
            }
        )
    }
}
```

---

## 📦 Installation via Swift Package Manager (SPM)

### In Xcode:
1. Select **File > Add Package Dependencies...**
2. Paste the repository URL:
   ```text
   https://github.com/aayush-gandhi-ios/SwiftUIRatingPopups.git
   ```
3. Select **Exact Version: 1.2.0** (or **Up to Next Major**) and click **Add Package**.
4. Link `SwiftUIRatingPopups` to your app target.

### In `Package.swift`:
```swift
dependencies: [
    .package(url: "https://github.com/aayush-gandhi-ios/SwiftUIRatingPopups.git", from: "1.2.0")
]
```

---

## ⚙️ Customization Options (`RatingPopupConfiguration`)

```swift
var config = RatingPopupConfiguration()
config.title = "Enjoying our App?"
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

## ❓ Frequently Asked Questions (FAQ)

<details>
<summary><b>How does SwiftUIRatingPopups protect my app from negative ratings?</b></summary>
The library provides smart two-step routing. When a user rates 4 or 5 stars, it prompts them to post their review on the App Store via StoreKit or a direct review deep link. If the user provides a lower rating (1-3 stars), it gracefully directs them to an internal feedback form or 1-tap direct founder support so you can resolve the issue privately without hurting your public App Store score.
</details>

<details>
<summary><b>Is StoreKit SKStoreReviewController integrated?</b></summary>
Yes! High ratings automatically request review via Apple's native <code>SKStoreReviewController</code> or open the direct App Store review URL if <code>appStoreId</code> is configured.
</details>

<details>
<summary><b>Which iOS and macOS versions are supported?</b></summary>
Supports iOS 16.0+ and macOS 13.0+ with modern SwiftUI animations, Layout protocols, and haptic feedback.
</details>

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
- Zero third-party dependencies

---

## 📄 License
This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.
