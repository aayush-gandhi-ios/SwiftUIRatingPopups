import SwiftUI

/// Unified Container View that switches among all rating popup styles.
public struct RatingPopupContainer: View {
    public var style: RatingPopupStyle
    public var config: RatingPopupConfiguration
    public var onRate: ((Double) -> Void)?
    public var onReviewSubmitted: ((RatingFeedbackResult) -> Void)?
    public var onDismiss: () -> Void

    public init(
        style: RatingPopupStyle,
        config: RatingPopupConfiguration = .default,
        onRate: ((Double) -> Void)? = nil,
        onReviewSubmitted: ((RatingFeedbackResult) -> Void)? = nil,
        onDismiss: @escaping () -> Void
    ) {
        self.style = style
        self.config = config
        self.onRate = onRate
        self.onReviewSubmitted = onReviewSubmitted
        self.onDismiss = onDismiss
    }

    public var body: some View {
        Group {
            switch style {
            // MARK: - ⭐️ Classic & Stars
            case .classicStars:
                ClassicStarsPopup(config: config) { rating in
                    onRate?(rating)
                    onReviewSubmitted?(RatingFeedbackResult(style: .classicStars, rating: rating))
                    onDismiss()
                } onDismiss: {
                    onDismiss()
                }

            case .heartPulse:
                HeartPulsePopup(config: config) { rating in
                    onRate?(rating)
                    onReviewSubmitted?(RatingFeedbackResult(style: .heartPulse, rating: rating))
                    onDismiss()
                } onDismiss: {
                    onDismiss()
                }

            case .minimalBottomSheet:
                MinimalBottomSheetPopup(config: config) { rating in
                    onRate?(rating)
                    onReviewSubmitted?(RatingFeedbackResult(style: .minimalBottomSheet, rating: rating))
                    onDismiss()
                } onDismiss: {
                    onDismiss()
                }

            // MARK: - 😃 Sentiment & Emoji
            case .emojiReaction:
                EmojiReactionPopup(config: config) { rating, review in
                    onRate?(rating)
                    onReviewSubmitted?(RatingFeedbackResult(style: .emojiReaction, rating: rating, reviewText: review))
                    onDismiss()
                } onDismiss: {
                    onDismiss()
                }

            case .thumbsQuickSentiment:
                ThumbsQuickPopup(config: config) { rating, tags in
                    onRate?(rating)
                    onReviewSubmitted?(RatingFeedbackResult(style: .thumbsQuickSentiment, rating: rating, selectedTags: tags))
                    onDismiss()
                } onDismiss: {
                    onDismiss()
                }

            case .swipeableTinderCard:
                SwipeableCardPopup(config: config) { rating in
                    onRate?(rating)
                    onReviewSubmitted?(RatingFeedbackResult(style: .swipeableTinderCard, rating: rating))
                    onDismiss()
                } onDismiss: {
                    onDismiss()
                }

            // MARK: - 📝 Reviews & Forms
            case .smartAppStoreReview:
                SmartAppStorePopup(config: config) { rating in
                    onRate?(rating)
                } onReviewSubmitted: { result in
                    onReviewSubmitted?(result)
                    onDismiss()
                } onDismiss: {
                    onDismiss()
                }

            case .detailedReview:
                DetailedReviewPopup(config: config) { result in
                    onRate?(result.rating)
                    onReviewSubmitted?(result)
                    onDismiss()
                } onDismiss: {
                    onDismiss()
                }

            case .bentoGridFeedback:
                BentoGridFeedbackPopup(config: config) { result in
                    onRate?(result.rating)
                    onReviewSubmitted?(result)
                    onDismiss()
                } onDismiss: {
                    onDismiss()
                }

            // MARK: - 📊 Metrics & NPS
            case .npsScore:
                NPSScorePopup(config: config) { rating, sentiment in
                    onRate?(rating)
                    onReviewSubmitted?(RatingFeedbackResult(style: .npsScore, rating: rating, reviewText: sentiment))
                    onDismiss()
                } onDismiss: {
                    onDismiss()
                }

            case .aspectBreakdown:
                AspectBreakdownPopup(config: config) { result in
                    onRate?(result.rating)
                    onReviewSubmitted?(result)
                    onDismiss()
                } onDismiss: {
                    onDismiss()
                }

            // MARK: - ✨ Modern & Gamified
            case .confettiDelight:
                ConfettiDelightPopup(config: config) { rating in
                    onRate?(rating)
                    onReviewSubmitted?(RatingFeedbackResult(style: .confettiDelight, rating: rating))
                    onDismiss()
                } onDismiss: {
                    onDismiss()
                }

            case .glassmorphicModern:
                GlassmorphicPopup(config: config) { rating in
                    onRate?(rating)
                    onReviewSubmitted?(RatingFeedbackResult(style: .glassmorphicModern, rating: rating))
                    onDismiss()
                } onDismiss: {
                    onDismiss()
                }

            case .compactPillToast:
                CompactPillToastPopup(config: config) { rating in
                    onRate?(rating)
                    onReviewSubmitted?(RatingFeedbackResult(style: .compactPillToast, rating: rating))
                    onDismiss()
                } onDismiss: {
                    onDismiss()
                }

            case .milestoneCelebration:
                MilestoneCelebrationPopup(config: config) { rating in
                    onRate?(rating)
                    onReviewSubmitted?(RatingFeedbackResult(style: .milestoneCelebration, rating: rating))
                    onDismiss()
                } onDismiss: {
                    onDismiss()
                }

            // MARK: - 🔥 5-Star Boosters (15 High-Converting Styles)
            case .indieDeveloperStory:
                IndieDeveloperStoryPopup(config: config) { rating in
                    onRate?(rating)
                    onReviewSubmitted?(RatingFeedbackResult(style: .indieDeveloperStory, rating: rating, didRequestAppStoreRedirect: true))
                    onDismiss()
                } onDismiss: {
                    onDismiss()
                }

            case .magneticLoveMeter:
                MagneticLoveMeterPopup(config: config) { rating in
                    onRate?(rating)
                    onReviewSubmitted?(RatingFeedbackResult(style: .magneticLoveMeter, rating: rating, didRequestAppStoreRedirect: rating >= 4.0))
                    onDismiss()
                } onDismiss: {
                    onDismiss()
                }

            case .communityGoalMilestone:
                CommunityGoalPopup(config: config) { rating in
                    onRate?(rating)
                    onReviewSubmitted?(RatingFeedbackResult(style: .communityGoalMilestone, rating: rating, didRequestAppStoreRedirect: true))
                    onDismiss()
                } onDismiss: {
                    onDismiss()
                }

            case .featureComplimentDelight:
                FeatureComplimentPopup(config: config) { rating, feature in
                    onRate?(rating)
                    onReviewSubmitted?(RatingFeedbackResult(style: .featureComplimentDelight, rating: rating, selectedTags: [feature], didRequestAppStoreRedirect: true))
                    onDismiss()
                } onDismiss: {
                    onDismiss()
                }

            case .perkUnlockReward:
                PerkUnlockRewardPopup(config: config) { rating in
                    onRate?(rating)
                    onReviewSubmitted?(RatingFeedbackResult(style: .perkUnlockReward, rating: rating, didRequestAppStoreRedirect: true))
                    onDismiss()
                } onDismiss: {
                    onDismiss()
                }

            case .smartNegativeInterceptor:
                SmartNegativeInterceptorPopup(config: config) { rating in
                    onRate?(rating)
                    onReviewSubmitted?(RatingFeedbackResult(style: .smartNegativeInterceptor, rating: rating, didRequestAppStoreRedirect: rating >= 5.0))
                    onDismiss()
                } onReviewSubmitted: { result in
                    onReviewSubmitted?(result)
                    onDismiss()
                } onDismiss: {
                    onDismiss()
                }

            case .superfanVIPInvite:
                SuperfanVIPPopup(config: config) { rating in
                    onRate?(rating)
                    onReviewSubmitted?(RatingFeedbackResult(style: .superfanVIPInvite, rating: rating, didRequestAppStoreRedirect: true))
                    onDismiss()
                } onDismiss: {
                    onDismiss()
                }

            case .streakFlameCelebration:
                StreakFlamePopup(config: config) { rating in
                    onRate?(rating)
                    onReviewSubmitted?(RatingFeedbackResult(style: .streakFlameCelebration, rating: rating, didRequestAppStoreRedirect: true))
                    onDismiss()
                } onDismiss: {
                    onDismiss()
                }

            case .timeSavedROI:
                TimeSavedROIPopup(config: config) { rating in
                    onRate?(rating)
                    onReviewSubmitted?(RatingFeedbackResult(style: .timeSavedROI, rating: rating, didRequestAppStoreRedirect: true))
                    onDismiss()
                } onDismiss: {
                    onDismiss()
                }

            case .hallOfFameBacker:
                HallOfFamePopup(config: config) { rating in
                    onRate?(rating)
                    onReviewSubmitted?(RatingFeedbackResult(style: .hallOfFameBacker, rating: rating, didRequestAppStoreRedirect: true))
                    onDismiss()
                } onDismiss: {
                    onDismiss()
                }

            case .mysteryDelightChest:
                MysteryChestPopup(config: config) { rating in
                    onRate?(rating)
                    onReviewSubmitted?(RatingFeedbackResult(style: .mysteryDelightChest, rating: rating, didRequestAppStoreRedirect: true))
                    onDismiss()
                } onDismiss: {
                    onDismiss()
                }

            case .davidVsGoliathIndie:
                DavidVsGoliathPopup(config: config) { rating in
                    onRate?(rating)
                    onReviewSubmitted?(RatingFeedbackResult(style: .davidVsGoliathIndie, rating: rating, didRequestAppStoreRedirect: true))
                    onDismiss()
                } onDismiss: {
                    onDismiss()
                }

            case .socialProofWall:
                SocialProofWallPopup(config: config) { rating in
                    onRate?(rating)
                    onReviewSubmitted?(RatingFeedbackResult(style: .socialProofWall, rating: rating, didRequestAppStoreRedirect: true))
                    onDismiss()
                } onDismiss: {
                    onDismiss()
                }

            case .roadmapVoteTicket:
                RoadmapVotePopup(config: config) { rating, feature in
                    onRate?(rating)
                    onReviewSubmitted?(RatingFeedbackResult(style: .roadmapVoteTicket, rating: rating, selectedTags: [feature], didRequestAppStoreRedirect: true))
                    onDismiss()
                } onDismiss: {
                    onDismiss()
                }

            case .coffeeTipHighFive:
                CoffeeTipPopup(config: config) { rating in
                    onRate?(rating)
                    onReviewSubmitted?(RatingFeedbackResult(style: .coffeeTipHighFive, rating: rating, didRequestAppStoreRedirect: true))
                    onDismiss()
                } onDismiss: {
                    onDismiss()
                }
            }
        }
    }
}

// MARK: - View Modifier
public struct RatingPopupModifier: ViewModifier {
    @Binding public var isPresented: Bool
    public var style: RatingPopupStyle
    public var config: RatingPopupConfiguration
    public var onRate: ((Double) -> Void)?
    public var onReviewSubmitted: ((RatingFeedbackResult) -> Void)?
    public var onDismiss: (() -> Void)?

    public func body(content: Content) -> some View {
        content
            .overlay(
                ZStack {
                    if isPresented {
                        // Dimmed Backdrop
                        Color.black.opacity(0.4)
                            .ignoresSafeArea()
                            .transition(.opacity)
                            .onTapGesture {
                                if config.dismissOnBackgroundTap {
                                    withAnimation(.spring(response: 0.35, dampingFraction: 0.75)) {
                                        isPresented = false
                                        onDismiss?()
                                    }
                                }
                            }

                        // Popup Placement
                        VStack {
                            if style == .compactPillToast {
                                Spacer()
                                popupView
                                    .padding(.bottom, 24)
                                    .transition(.move(edge: .bottom).combined(with: .opacity))
                            } else if style == .minimalBottomSheet {
                                Spacer()
                                popupView
                                    .transition(.move(edge: .bottom).combined(with: .opacity))
                            } else {
                                Spacer()
                                popupView
                                    .transition(.scale(scale: 0.85).combined(with: .opacity))
                                Spacer()
                            }
                        }
                        .padding(.horizontal, style == .minimalBottomSheet ? 0 : 20)
                        .zIndex(999)
                    }
                }
                .animation(.spring(response: 0.35, dampingFraction: 0.75), value: isPresented)
            )
    }

    private var popupView: some View {
        RatingPopupContainer(
            style: style,
            config: config,
            onRate: { rating in
                onRate?(rating)
            },
            onReviewSubmitted: { result in
                onReviewSubmitted?(result)
                withAnimation {
                    isPresented = false
                }
            },
            onDismiss: {
                withAnimation {
                    isPresented = false
                }
                onDismiss?()
            }
        )
    }
}

// MARK: - View Extension
public extension View {
    /// Present any of the 30 custom rating/review popups with clean plug-and-play syntax.
    func ratingPopup(
        isPresented: Binding<Bool>,
        style: RatingPopupStyle = .classicStars,
        config: RatingPopupConfiguration = .default,
        onRate: ((Double) -> Void)? = nil,
        onReviewSubmitted: ((RatingFeedbackResult) -> Void)? = nil,
        onDismiss: (() -> Void)? = nil
    ) -> some View {
        self.modifier(
            RatingPopupModifier(
                isPresented: isPresented,
                style: style,
                config: config,
                onRate: onRate,
                onReviewSubmitted: onReviewSubmitted,
                onDismiss: onDismiss
            )
        )
    }
}
