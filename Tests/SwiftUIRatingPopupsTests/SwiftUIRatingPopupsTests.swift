import XCTest
@testable import SwiftUIRatingPopups

final class SwiftUIRatingPopupsTests: XCTestCase {
    func testAll15StylesExist() {
        XCTAssertEqual(RatingPopupStyle.allCases.count, 15)
    }

    func testNPSPromoterClassification() {
        let promoterResult = RatingFeedbackResult(style: .npsScore, rating: 10)
        XCTAssertTrue(promoterResult.sentimentCategory.contains("Promoter"))

        let passiveResult = RatingFeedbackResult(style: .npsScore, rating: 8)
        XCTAssertTrue(passiveResult.sentimentCategory.contains("Passive"))

        let detractorResult = RatingFeedbackResult(style: .npsScore, rating: 4)
        XCTAssertTrue(detractorResult.sentimentCategory.contains("Detractor"))
    }

    func testFormattedSummary() {
        let result = RatingFeedbackResult(
            style: .detailedReview,
            rating: 5.0,
            reviewText: "Incredible app!",
            selectedTags: ["Speed", "Design"]
        )
        let summary = result.formattedSummary
        XCTAssertTrue(summary.contains("Incredible app!"))
        XCTAssertTrue(summary.contains("Speed, Design"))
    }

    func testConfigurationDefaults() {
        let config = RatingPopupConfiguration.default
        XCTAssertEqual(config.appStoreThreshold, 4)
        XCTAssertTrue(config.enableHaptics)
        XCTAssertFalse(config.availableTags.isEmpty)
        XCTAssertFalse(config.aspectCategories.isEmpty)
    }
}
