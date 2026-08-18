import Foundation

/// Unified data model emitted when a user submits a rating, review, or sentiment feedback.
public struct RatingFeedbackResult: Identifiable, Sendable {
    public let id: UUID
    public let style: RatingPopupStyle
    public let rating: Double
    public let reviewText: String?
    public let selectedTags: [String]
    public let aspectRatings: [String: Int]
    public let timestamp: Date
    public let didRequestAppStoreRedirect: Bool

    public init(
        id: UUID = UUID(),
        style: RatingPopupStyle,
        rating: Double,
        reviewText: String? = nil,
        selectedTags: [String] = [],
        aspectRatings: [String: Int] = [:],
        timestamp: Date = Date(),
        didRequestAppStoreRedirect: Bool = false
    ) {
        self.id = id
        self.style = style
        self.rating = rating
        self.reviewText = reviewText
        self.selectedTags = selectedTags
        self.aspectRatings = aspectRatings
        self.timestamp = timestamp
        self.didRequestAppStoreRedirect = didRequestAppStoreRedirect
    }

    /// Computed sentiment category based on rating.
    public var sentimentCategory: String {
        switch style {
        case .npsScore:
            if rating >= 9 { return "Promoter (NPS)" }
            if rating >= 7 { return "Passive (NPS)" }
            return "Detractor (NPS)"
        case .thumbsQuickSentiment:
            return rating >= 1 ? "Positive (Thumbs Up)" : "Negative (Thumbs Down)"
        default:
            if rating >= 4.0 { return "Very Positive ⭐️" }
            if rating >= 3.0 { return "Neutral 😐" }
            return "Needs Improvement ⚠️"
        }
    }

    /// Summary description formatted for logs and analytics.
    public var formattedSummary: String {
        var parts: [String] = []
        parts.append("Style: \(style.rawValue)")
        parts.append("Rating: \(String(format: "%.1f", rating))")
        if let review = reviewText, !review.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
            parts.append("Review: \"\(review)\"")
        }
        if !selectedTags.isEmpty {
            parts.append("Tags: [\(selectedTags.joined(separator: ", "))]")
        }
        if !aspectRatings.isEmpty {
            let aspects = aspectRatings.map { "\($0.key): \($0.value)/5" }.joined(separator: ", ")
            parts.append("Aspects: {\(aspects)}")
        }
        if didRequestAppStoreRedirect {
            parts.append("🚀 App Store Redirect Triggered")
        }
        return parts.joined(separator: " | ")
    }
}
