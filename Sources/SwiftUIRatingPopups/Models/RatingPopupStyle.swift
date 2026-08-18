import SwiftUI

/// The 15 distinctive styles of Rating & Review popups provided by the library.
public enum RatingPopupStyle: String, CaseIterable, Identifiable, Sendable {
    case classicStars = "Classic 5-Star Alert"
    case emojiReaction = "Emoji Mood Reaction"
    case heartPulse = "Heart Pulse Meter"
    case smartAppStoreReview = "Smart App Store Router"
    case minimalBottomSheet = "Minimalist Bottom Sheet"
    case detailedReview = "Detailed Review & Tags"
    case npsScore = "NPS 0-10 Score Slider"
    case confettiDelight = "Confetti Delight Celebration"
    case thumbsQuickSentiment = "Thumbs Quick Sentiment"
    case glassmorphicModern = "Glassmorphic Neon Card"
    case compactPillToast = "Compact Floating Toast"
    case aspectBreakdown = "Aspect Breakdown Rating"
    case swipeableTinderCard = "Swipeable Sentiment Card"
    case milestoneCelebration = "Milestone Achievement Modal"
    case bentoGridFeedback = "Bento Grid Feedback Hub"

    public var id: String { rawValue }

    /// High-level category grouping for catalog organization.
    public var category: Category {
        switch self {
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
        case .milestoneCelebration: return "trophy.fill"
        case .bentoGridFeedback: return "square.grid.2x2.fill"
        }
    }

    /// Short explanation of when and why to use this style.
    public var description: String {
        switch self {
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
        case all = "All Styles"
        case classic = "Classic & Stars"
        case sentiment = "Sentiment & Emoji"
        case reviewAndFeedback = "Reviews & Forms"
        case metrics = "NPS & Metrics"
        case modernAndGamified = "Modern & Gamified"

        public var icon: String {
            switch self {
            case .all: return "square.grid.2x2"
            case .classic: return "star"
            case .sentiment: return "face.smiling"
            case .reviewAndFeedback: return "square.and.pencil"
            case .metrics: return "chart.xyaxis.line"
            case .modernAndGamified: return "sparkles"
            }
        }
    }
}
