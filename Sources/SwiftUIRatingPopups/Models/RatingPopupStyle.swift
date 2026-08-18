import SwiftUI

/// The distinctive styles of Rating & Review popups provided by the library.
public enum RatingPopupStyle: String, CaseIterable, Identifiable, Sendable {
    // MARK: - 🔥 5-Star Boosters (Psychological & High-Conversion)
    case indieDeveloperStory = "Indie Developer Note"
    case magneticLoveMeter = "Magnetic 5-Star Love Meter"
    case communityGoalMilestone = "5,000 Milestone Goal"
    case featureComplimentDelight = "Feature Gratitude Priming"
    case perkUnlockReward = "Celebration Perk Reward"
    case smartNegativeInterceptor = "Founder Support Interceptor"
    case superfanVIPInvite = "Top 5% Superfan VIP Badge"
    case streakFlameCelebration = "Streak Flame Celebration 🔥"
    case timeSavedROI = "Value & Time Saved ROI ⏱️"
    case hallOfFameBacker = "Reviewer Hall of Fame 🏆"
    case mysteryDelightChest = "Mystery Surprise Chest 🎁"
    case davidVsGoliathIndie = "Indie vs Big Tech Shield 🛡️"
    case socialProofWall = "Social Proof Testimonials 🌟"
    case roadmapVoteTicket = "Roadmap Priority Vote 🗳️"
    case coffeeTipHighFive = "Virtual Coffee High-Five ☕️"

    // MARK: - ⭐️ Classic & Stars
    case classicStars = "Classic 5-Star Alert"
    case heartPulse = "Heart Pulse Meter"
    case minimalBottomSheet = "Minimalist Bottom Sheet"

    // MARK: - 😃 Sentiment & Emotions
    case emojiReaction = "Emoji Mood Reaction"
    case thumbsQuickSentiment = "Thumbs Quick Sentiment"
    case swipeableTinderCard = "Swipeable Sentiment Card"

    // MARK: - 📝 Review & Feedback Forms
    case smartAppStoreReview = "Smart App Store Router"
    case detailedReview = "Detailed Review & Tags"
    case bentoGridFeedback = "Bento Grid Feedback Hub"

    // MARK: - 📊 Metrics & NPS
    case npsScore = "NPS 0-10 Score Slider"
    case aspectBreakdown = "Aspect Breakdown Rating"

    // MARK: - ✨ Modern & Gamified
    case confettiDelight = "Confetti Delight Celebration"
    case glassmorphicModern = "Glassmorphic Neon Card"
    case compactPillToast = "Compact Floating Toast"
    case milestoneCelebration = "Milestone Achievement Modal"

    public var id: String { rawValue }

    /// High-level category grouping for catalog organization.
    public var category: Category {
        switch self {
        case .indieDeveloperStory, .magneticLoveMeter, .communityGoalMilestone,
             .featureComplimentDelight, .perkUnlockReward, .smartNegativeInterceptor,
             .superfanVIPInvite, .streakFlameCelebration, .timeSavedROI,
             .hallOfFameBacker, .mysteryDelightChest, .davidVsGoliathIndie,
             .socialProofWall, .roadmapVoteTicket, .coffeeTipHighFive:
            return .fiveStarBoosters
        case .classicStars, .heartPulse, .minimalBottomSheet:
            return .classic
        case .emojiReaction, .thumbsQuickSentiment, .swipeableTinderCard:
            return .sentiment
        case .smartAppStoreReview, .detailedReview, .bentoGridFeedback:
            return .reviewAndFeedback
        case .npsScore, .aspectBreakdown:
            return .metrics
        case .confettiDelight, .glassmorphicModern, .milestoneCelebration, .compactPillToast:
            return .modernAndGamified
        }
    }

    /// SF Symbol icon name representing the popup.
    public var iconName: String {
        switch self {
        // 5-Star Boosters
        case .indieDeveloperStory: return "person.crop.circle.badge.fill"
        case .magneticLoveMeter: return "bolt.heart.fill"
        case .communityGoalMilestone: return "chart.line.uptrend.xyaxis.circle.fill"
        case .featureComplimentDelight: return "gift.fill"
        case .perkUnlockReward: return "crown.fill"
        case .smartNegativeInterceptor: return "shield.checkered"
        case .superfanVIPInvite: return "medal.fill"
        case .streakFlameCelebration: return "flame.fill"
        case .timeSavedROI: return "clock.badge.checkmark.fill"
        case .hallOfFameBacker: return "trophy.fill"
        case .mysteryDelightChest: return "shippingbox.fill"
        case .davidVsGoliathIndie: return "shield.lefthalf.filled"
        case .socialProofWall: return "quote.bubble.fill"
        case .roadmapVoteTicket: return "hand.raised.square.fill"
        case .coffeeTipHighFive: return "cup.and.saucer.fill"

        // Classic & Sentiment
        case .classicStars: return "star.fill"
        case .emojiReaction: return "face.smiling.fill"
        case .heartPulse: return "heart.fill"
        case .smartAppStoreReview: return "arrow.triangle.branch"
        case .minimalBottomSheet: return "rectangle.bottomhalf.filled"
        case .detailedReview: return "text.badge.plus"
        case .npsScore: return "slider.horizontal.3"
        case .confettiDelight: return "party.popper.fill"
        case .thumbsQuickSentiment: return "hand.thumbsup.fill"
        case .glassmorphicModern: return "sparkles.rectangle.stack.fill"
        case .compactPillToast: return "capsule.portrait.fill"
        case .aspectBreakdown: return "chart.bar.xaxis"
        case .swipeableTinderCard: return "hand.draw.fill"
        case .milestoneCelebration: return "rosette"
        case .bentoGridFeedback: return "square.grid.2x2.fill"
        }
    }

    /// Short explanation of when and why to use this style.
    public var description: String {
        switch self {
        // 5-Star Boosters
        case .streakFlameCelebration:
            return "Habit streak trigger: Celebrates user streak (e.g. 7-Day Streak) and leverages pride to gain 5 stars."
        case .timeSavedROI:
            return "Value reminder: Demonstrates measurable hours saved and value delivered before prompting for 5 stars."
        case .hallOfFameBacker:
            return "Prestige trigger: Offers user a spot on the in-app Hall of Fame & Update Notes for giving 5 stars."
        case .mysteryDelightChest:
            return "Curiosity variable reward: An interactive treasure chest that unlocks VIP supporter status on review."
        case .davidVsGoliathIndie:
            return "Underdog narrative: Asks user to champion indie developers against massive Big Tech corporations."
        case .socialProofWall:
            return "Herd behavior: Displays real glowing 5-star testimonials from other users to trigger copycat reviews."
        case .roadmapVoteTicket:
            return "Co-creation trigger: Lets user cast a vote for upcoming features by leaving a 5-star App Store review."
        case .coffeeTipHighFive:
            return "Virtual tip jar: Asks for a FREE 5-star review as the ultimate tip for a hardworking team."
        case .indieDeveloperStory:
            return "Emotional reciprocity: Solo developer / small team note that dramatically boosts 5-star ratings."
        case .magneticLoveMeter:
            return "Physics-based slider that snaps magnetically to 5 stars with haptic feedback & confetti."
        case .communityGoalMilestone:
            return "Goal gradient effect: Shows a live community goal (e.g. 4,890 / 5,000 reviews) to motivate 5-star taps."
        case .featureComplimentDelight:
            return "Cognitive priming: Asks which feature the user loved first, then converts into a 5-star App Store review."
        case .perkUnlockReward:
            return "Gamified incentive: Unlocks a celebratory VIP app icon/theme badge upon leaving feedback."
        case .smartNegativeInterceptor:
            return "Rating shield: Directly redirects dissatisfied users to a 1-tap Founder Live Chat instead of the App Store."
        case .superfanVIPInvite:
            return "Exclusivity trigger: Recognizes user as a top 5% active power-user and asks for an VIP review."

        // Classic & Other Styles
        case .classicStars:
            return "Standard clean 5-star modal card with spring feedback, rate & cancel buttons."
        case .emojiReaction:
            return "5 expressive animated mood emojis (Terrible to Amazing) with bounce physics."
        case .heartPulse:
            return "Pulsing heart rating scale (1-5) with rhythmic heartbeat particle effects."
        case .smartAppStoreReview:
            return "Intelligent two-step router: High ratings open App Store; low ratings open internal feedback."
        case .minimalBottomSheet:
            return "Apple-style half-sheet modal with interactive swipe-to-rate star track."
        case .detailedReview:
            return "Comprehensive feedback form with 5 stars, multi-select tag chips, and text review box."
        case .npsScore:
            return "0-10 Net Promoter Score gauge with Detractor, Passive, and Promoter zones."
        case .confettiDelight:
            return "Gamified burst with particle confetti explosion when giving high ratings."
        case .thumbsQuickSentiment:
            return "Fast binary sentiment (Loved it / Needs work) with optional quick-reason chips."
        case .glassmorphicModern:
            return "Frosted glassmorphism background with glowing stars and neon gradient accents."
        case .compactPillToast:
            return "Non-blocking floating pill at screen top/bottom for quick inline rating."
        case .aspectBreakdown:
            return "Multi-criteria rating (Design, Speed, Support, Value) with live composite score."
        case .swipeableTinderCard:
            return "Interactive card you swipe right for love or left for constructive feedback."
        case .milestoneCelebration:
            return "Celebratory popup highlighting user milestone with reward badge and review prompt."
        case .bentoGridFeedback:
            return "Modern iOS Bento box layout combining stars, tags, and review options."
        }
    }

    public enum Category: String, CaseIterable, Sendable {
        case all = "All Popups (30)"
        case fiveStarBoosters = "🔥 5-Star Boosters (15)"
        case classic = "Classic & Stars"
        case sentiment = "Sentiment & Emoji"
        case reviewAndFeedback = "Reviews & Forms"
        case metrics = "NPS & Metrics"
        case modernAndGamified = "Modern & Gamified"

        public var icon: String {
            switch self {
            case .all: return "square.grid.3x3.fill"
            case .fiveStarBoosters: return "flame.fill"
            case .classic: return "star"
            case .sentiment: return "face.smiling"
            case .reviewAndFeedback: return "square.and.pencil"
            case .metrics: return "chart.xyaxis.line"
            case .modernAndGamified: return "sparkles"
            }
        }
    }
}
