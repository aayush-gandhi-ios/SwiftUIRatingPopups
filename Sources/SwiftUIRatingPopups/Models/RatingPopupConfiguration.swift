import SwiftUI

/// Configuration model to customize texts, colors, thresholds, and behavior across all rating popups.
public struct RatingPopupConfiguration: Sendable {
    // MARK: - Texts & Copy
    public var title: String
    public var subtitle: String
    public var positiveActionTitle: String
    public var negativeActionTitle: String
    public var reviewPlaceholder: String
    public var successTitle: String
    public var successSubtitle: String

    // MARK: - Aesthetics & Themes
    public var accentColor: Color
    public var secondaryAccentColor: Color
    public var cardBackgroundColor: Color?
    public var cornerRadius: CGFloat
    public var isGlassmorphic: Bool

    // MARK: - Smart Routing & Conversion
    /// Ratings greater than or equal to this threshold will be prompted for App Store review.
    public var appStoreThreshold: Int
    /// Optional Apple App ID (e.g. "1234567890") to open direct write-review deep link.
    public var appStoreId: String?

    // MARK: - 5-Star Booster & Psychological Trigger Configs
    public var developerName: String
    public var developerRole: String
    public var developerMessage: String
    public var communityCurrentCount: Int
    public var communityTargetCount: Int
    public var rewardBadgeTitle: String
    public var founderEmail: String

    // Streak & ROI Boosters
    public var streakDaysCount: Int
    public var hoursSavedCount: Double
    public var tasksCrushedCount: Int
    public var roadmapFeatures: [String]

    // MARK: - Tags & Custom Options
    public var availableTags: [String]
    public var aspectCategories: [String]
    public var milestoneTitle: String
    public var milestoneSubtitle: String
    public var milestoneIcon: String

    // MARK: - Behaviors
    public var enableHaptics: Bool
    public var autoDismissDelay: Double?
    public var dismissOnBackgroundTap: Bool
    public var showDismissButton: Bool

    public init(
        title: String = "Enjoying our App?",
        subtitle: String = "Your feedback helps us build a better experience for you.",
        positiveActionTitle: String = "Submit Rating",
        negativeActionTitle: String = "Not Now",
        reviewPlaceholder: String = "Tell us what you loved or what we can improve...",
        successTitle: String = "Thank You!",
        successSubtitle: String = "We truly appreciate your valuable feedback.",
        accentColor: Color = .indigo,
        secondaryAccentColor: Color = .purple,
        cardBackgroundColor: Color? = nil,
        cornerRadius: CGFloat = 24,
        isGlassmorphic: Bool = false,
        appStoreThreshold: Int = 4,
        appStoreId: String? = nil,
        developerName: String = "Aayush",
        developerRole: String = "Lead Developer",
        developerMessage: String = "Hey there! I build and maintain this app with passion. If it brought you value today, a quick 5-star rating keeps future updates free and means the world to me!",
        communityCurrentCount: Int = 4872,
        communityTargetCount: Int = 5000,
        rewardBadgeTitle: String = "VIP Gold Supporter Badge",
        founderEmail: String = "feedback@yourapp.com",
        streakDaysCount: Int = 7,
        hoursSavedCount: Double = 4.5,
        tasksCrushedCount: Int = 48,
        roadmapFeatures: [String] = [
            "🤖 AI Smart Auto-Sort",
            "🎨 Custom App Icons & Themes",
            "⌚️ Apple Watch Widget",
            "⚡️ Offline Fast Sync"
        ],
        availableTags: [String] = [
            "⚡️ Super Fast",
            "🎨 Sleek Design",
            "🚀 Easy to Use",
            "💡 Feature Idea",
            "🐛 Bug Found",
            "✨ Helpful Support"
        ],
        aspectCategories: [String] = [
            "User Interface",
            "Performance",
            "Features",
            "Reliability"
        ],
        milestoneTitle: String = "Level 5 Unlocked! 🎉",
        milestoneSubtitle: String = "You've been crushing your goals. How has your experience been?",
        milestoneIcon: String = "trophy.fill",
        enableHaptics: Bool = true,
        autoDismissDelay: Double? = nil,
        dismissOnBackgroundTap: Bool = true,
        showDismissButton: Bool = true
    ) {
        self.title = title
        self.subtitle = subtitle
        self.positiveActionTitle = positiveActionTitle
        self.negativeActionTitle = negativeActionTitle
        self.reviewPlaceholder = reviewPlaceholder
        self.successTitle = successTitle
        self.successSubtitle = successSubtitle
        self.accentColor = accentColor
        self.secondaryAccentColor = secondaryAccentColor
        self.cardBackgroundColor = cardBackgroundColor
        self.cornerRadius = cornerRadius
        self.isGlassmorphic = isGlassmorphic
        self.appStoreThreshold = appStoreThreshold
        self.appStoreId = appStoreId
        self.developerName = developerName
        self.developerRole = developerRole
        self.developerMessage = developerMessage
        self.communityCurrentCount = communityCurrentCount
        self.communityTargetCount = communityTargetCount
        self.rewardBadgeTitle = rewardBadgeTitle
        self.founderEmail = founderEmail
        self.streakDaysCount = streakDaysCount
        self.hoursSavedCount = hoursSavedCount
        self.tasksCrushedCount = tasksCrushedCount
        self.roadmapFeatures = roadmapFeatures
        self.availableTags = availableTags
        self.aspectCategories = aspectCategories
        self.milestoneTitle = milestoneTitle
        self.milestoneSubtitle = milestoneSubtitle
        self.milestoneIcon = milestoneIcon
        self.enableHaptics = enableHaptics
        self.autoDismissDelay = autoDismissDelay
        self.dismissOnBackgroundTap = dismissOnBackgroundTap
        self.showDismissButton = showDismissButton
    }

    /// Default standard configuration
    public static var `default`: RatingPopupConfiguration {
        RatingPopupConfiguration()
    }
}
