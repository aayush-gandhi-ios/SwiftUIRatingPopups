import SwiftUI

#if canImport(UIKit)
import UIKit
#elseif canImport(AppKit)
import AppKit
#endif

/// A full-featured Demo Catalog & Live Playground view to test every single rating popup style.
public struct RatingPopupsDemoView: View {
    @State private var selectedCategory: RatingPopupStyle.Category = .all
    @State private var activeStyle: RatingPopupStyle = .classicStars
    @State private var isShowingPopup: Bool = false
    @State private var selectedTab: DemoTab = .catalog

    // Customizer Playground State
    @State private var customTitle: String = "Enjoying our App?"
    @State private var customSubtitle: String = "Your feedback helps us improve your daily experience."
    @State private var selectedColorIndex: Int = 0
    @State private var hapticsEnabled: Bool = true
    @State private var appStoreThreshold: Int = 4

    // Live Event Logs
    @State private var eventLogs: [RatingFeedbackResult] = []
    @State private var showLogsSheet: Bool = false

    private let themeColors: [(name: String, color: Color, secondary: Color)] = [
        ("Indigo Dream", .indigo, .purple),
        ("Sunset Orange", .orange, .pink),
        ("Emerald Mint", .mint, .teal),
        ("Royal Purple", .purple, .blue),
        ("Crimson Rose", .pink, .red),
        ("Golden Amber", .yellow, .orange)
    ]

    private var activeConfig: RatingPopupConfiguration {
        var config = RatingPopupConfiguration.default
        config.title = customTitle
        config.subtitle = customSubtitle
        config.accentColor = themeColors[selectedColorIndex].color
        config.secondaryAccentColor = themeColors[selectedColorIndex].secondary
        config.enableHaptics = hapticsEnabled
        config.appStoreThreshold = appStoreThreshold
        return config
    }

    private var filteredStyles: [RatingPopupStyle] {
        if selectedCategory == .all {
            return RatingPopupStyle.allCases
        }
        return RatingPopupStyle.allCases.filter { $0.category == selectedCategory }
    }

    public init() {}

    public var body: some View {
        NavigationView {
            ZStack {
                Color.popupGroupedBackground
                    .ignoresSafeArea()

                VStack(spacing: 0) {
                    // Segmented Mode Bar
                    Picker("Mode", selection: $selectedTab) {
                        ForEach(DemoTab.allCases, id: \.self) { tab in
                            Label(tab.rawValue, systemImage: tab.icon).tag(tab)
                        }
                    }
                    .pickerStyle(.segmented)
                    .padding(.horizontal)
                    .padding(.top, 8)
                    .padding(.bottom, 12)

                    // Tab Contents
                    switch selectedTab {
                    case .catalog:
                        catalogView
                    case .playground:
                        playgroundView
                    case .codeGenerator:
                        codeGeneratorView
                    }
                }
            }
            .navigationTitle("⭐️ Rating Popups")
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    Button(action: { showLogsSheet = true }) {
                        ZStack(alignment: .topTrailing) {
                            Image(systemName: "list.bullet.rectangle.portrait")
                                .font(.system(size: 16))

                            if !eventLogs.isEmpty {
                                Circle()
                                    .fill(Color.red)
                                    .frame(width: 8, height: 8)
                                    .offset(x: 2, y: -2)
                            }
                        }
                    }
                }
            }
            .sheet(isPresented: $showLogsSheet) {
                eventLogsSheetView
            }
            // Central Popup Presenter
            .ratingPopup(
                isPresented: $isShowingPopup,
                style: activeStyle,
                config: activeConfig,
                onRate: { rating in
                    let log = RatingFeedbackResult(style: activeStyle, rating: rating)
                    eventLogs.insert(log, at: 0)
                },
                onReviewSubmitted: { result in
                    eventLogs.insert(result, at: 0)
                },
                onDismiss: {
                    // dismiss handler
                }
            )
        }
    }

    // MARK: - Tab 1: Catalog Screen
    private var catalogView: some View {
        ScrollView {
            VStack(spacing: 16) {
                // Hero Banner
                heroBanner

                // Category Filter Pills
                categorySelector

                // Popups Grid
                LazyVStack(spacing: 14) {
                    ForEach(filteredStyles) { style in
                        popupCard(for: style)
                    }
                }
                .padding(.horizontal)
                .padding(.bottom, 32)
            }
        }
    }

    private var heroBanner: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Text("30 Plug & Play Designs 🔥")
                    .font(.system(size: 12, weight: .bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.indigo.opacity(0.15))
                    .foregroundColor(.indigo)
                    .cornerRadius(20)

                Spacer()

                HStack(spacing: 4) {
                    Image(systemName: "hand.tap")
                    Text("Tap to test live")
                }
                .font(.system(size: 12, weight: .medium))
                .foregroundColor(.secondary)
            }

            Text("Interactive Rating & Review Components")
                .font(.system(size: 20, weight: .bold, design: .rounded))

            Text("Explore and customize production-ready popup dialogs with animations, haptics, and App Store routing.")
                .font(.system(size: 13))
                .foregroundColor(.secondary)
        }
        .padding(18)
        .background(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .fill(Color.popupSecondaryGroupedBackground)
        )
        .padding(.horizontal)
    }

    private var categorySelector: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                ForEach(RatingPopupStyle.Category.allCases, id: \.self) { cat in
                    let isSelected = selectedCategory == cat
                    Button(action: {
                        withAnimation(.spring(response: 0.3)) {
                            selectedCategory = cat
                        }
                    }) {
                        HStack(spacing: 6) {
                            Image(systemName: cat.icon)
                            Text(cat.rawValue)
                        }
                        .font(.system(size: 13, weight: isSelected ? .bold : .medium))
                        .padding(.horizontal, 14)
                        .padding(.vertical, 8)
                        .background(isSelected ? Color.indigo : Color.popupSecondaryGroupedBackground)
                        .foregroundColor(isSelected ? .white : .primary)
                        .cornerRadius(20)
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(.horizontal)
        }
    }

    private func popupCard(for style: RatingPopupStyle) -> some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack(alignment: .top, spacing: 14) {
                // Icon Box
                ZStack {
                    RoundedRectangle(cornerRadius: 14, style: .continuous)
                        .fill(LinearGradient(colors: [Color.indigo.opacity(0.2), Color.purple.opacity(0.15)], startPoint: .topLeading, endPoint: .bottomTrailing))
                        .frame(width: 48, height: 48)

                    Image(systemName: style.iconName)
                        .font(.system(size: 22))
                        .foregroundColor(.indigo)
                }

                VStack(alignment: .leading, spacing: 4) {
                    HStack {
                        Text(style.rawValue)
                            .font(.system(size: 16, weight: .bold, design: .rounded))

                        Spacer()

                        Text(style.category.rawValue)
                            .font(.system(size: 10, weight: .semibold))
                            .padding(.horizontal, 8)
                            .padding(.vertical, 3)
                            .background(Color.popupTertiaryGroupedBackground)
                            .foregroundColor(.secondary)
                            .cornerRadius(8)
                    }

                    Text(style.description)
                        .font(.system(size: 12))
                        .foregroundColor(.secondary)
                        .lineLimit(2)
                }
            }

            // Trigger Button
            Button(action: {
                activeStyle = style
                isShowingPopup = true
            }) {
                HStack {
                    Image(systemName: "play.fill")
                        .font(.system(size: 11))
                    Text("Try Live Popup")
                        .font(.system(size: 14, weight: .semibold))
                    Spacer()
                    Image(systemName: "chevron.right")
                        .font(.system(size: 12))
                }
                .foregroundColor(.indigo)
                .padding(.horizontal, 14)
                .padding(.vertical, 10)
                .background(Color.indigo.opacity(0.08))
                .cornerRadius(12)
            }
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .fill(Color.popupSecondaryGroupedBackground)
                .shadow(color: Color.black.opacity(0.04), radius: 8, y: 4)
        )
    }

    // MARK: - Tab 2: Playground & Customizer
    private var playgroundView: some View {
        ScrollView {
            VStack(spacing: 20) {
                // Style Picker Card
                VStack(alignment: .leading, spacing: 12) {
                    Text("Select Popup Style")
                        .font(.system(size: 14, weight: .bold))
                        .foregroundColor(.secondary)

                    Picker("Popup Style", selection: $activeStyle) {
                        ForEach(RatingPopupStyle.allCases) { style in
                            Text(style.rawValue).tag(style)
                        }
                    }
                    .pickerStyle(.menu)
                    .padding(10)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color.popupTertiaryGroupedBackground)
                    .cornerRadius(12)
                }
                .padding(16)
                .background(RoundedRectangle(cornerRadius: 16).fill(Color.popupSecondaryGroupedBackground))

                // Text & Appearance Settings
                VStack(alignment: .leading, spacing: 16) {
                    Text("Customization")
                        .font(.system(size: 14, weight: .bold))
                        .foregroundColor(.secondary)

                    VStack(alignment: .leading, spacing: 6) {
                        Text("Title")
                            .font(.system(size: 12, weight: .medium))
                        TextField("Title", text: $customTitle)
                            .textFieldStyle(.roundedBorder)
                    }

                    VStack(alignment: .leading, spacing: 6) {
                        Text("Subtitle")
                            .font(.system(size: 12, weight: .medium))
                        TextField("Subtitle", text: $customSubtitle)
                            .textFieldStyle(.roundedBorder)
                    }

                    // Color Palette
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Accent Theme")
                            .font(.system(size: 12, weight: .medium))

                        HStack(spacing: 12) {
                            ForEach(themeColors.indices, id: \.self) { idx in
                                let theme = themeColors[idx]
                                Circle()
                                    .fill(LinearGradient(colors: [theme.color, theme.secondary], startPoint: .topLeading, endPoint: .bottomTrailing))
                                    .frame(width: 34, height: 34)
                                    .overlay(
                                        Circle()
                                            .stroke(Color.primary, lineWidth: selectedColorIndex == idx ? 3 : 0)
                                    )
                                    .onTapGesture {
                                        selectedColorIndex = idx
                                    }
                            }
                        }
                    }

                    // Haptics Switch
                    Toggle("Enable Physical Haptics", isOn: $hapticsEnabled)
                        .font(.system(size: 14))

                    // App Store Threshold
                    VStack(alignment: .leading, spacing: 4) {
                        HStack {
                            Text("App Store Rating Threshold")
                                .font(.system(size: 13))
                            Spacer()
                            Text("\(appStoreThreshold) Stars & above")
                                .font(.system(size: 12, weight: .bold))
                                .foregroundColor(.indigo)
                        }
                        Stepper("App Store Rating Threshold: \(appStoreThreshold)", value: $appStoreThreshold, in: 1...5)
                            .labelsHidden()
                    }
                }
                .padding(16)
                .background(RoundedRectangle(cornerRadius: 16).fill(Color.popupSecondaryGroupedBackground))

                // Launch Button
                Button(action: {
                    isShowingPopup = true
                }) {
                    HStack {
                        Image(systemName: "sparkles")
                        Text("Launch Custom \(activeStyle.rawValue)")
                    }
                    .font(.system(size: 16, weight: .bold))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16)
                    .background(
                        LinearGradient(
                            colors: [themeColors[selectedColorIndex].color, themeColors[selectedColorIndex].secondary],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .cornerRadius(16)
                    .shadow(color: themeColors[selectedColorIndex].color.opacity(0.35), radius: 12, y: 6)
                }
                .padding(.horizontal)
            }
            .padding()
        }
    }

    // MARK: - Tab 3: Code Generator
    private var codeGeneratorView: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                VStack(alignment: .leading, spacing: 6) {
                    Text("SwiftUI Integration")
                        .font(.system(size: 20, weight: .bold, design: .rounded))

                    Text("Just add 1 view modifier to any of your views to trigger this popup instantly.")
                        .font(.system(size: 13))
                        .foregroundColor(.secondary)
                }

                // Style Selector
                Picker("Target Style", selection: $activeStyle) {
                    ForEach(RatingPopupStyle.allCases) { style in
                        Text(style.rawValue).tag(style)
                    }
                }
                .pickerStyle(.menu)
                .padding(10)
                .background(Color.popupSecondaryGroupedBackground)
                .cornerRadius(12)

                // Code Snippet Box
                VStack(alignment: .leading, spacing: 12) {
                    HStack {
                        Label("ContentView.swift", systemImage: "swift")
                            .font(.system(size: 13, weight: .bold, design: .monospaced))
                            .foregroundColor(.secondary)

                        Spacer()

                        Button(action: {
                            copyToClipboard(generatedCode)
                        }) {
                            HStack(spacing: 4) {
                                Image(systemName: "doc.on.doc")
                                Text("Copy")
                            }
                            .font(.system(size: 12, weight: .semibold))
                            .foregroundColor(.indigo)
                        }
                    }

                    Text(generatedCode)
                        .font(.system(size: 12, design: .monospaced))
                        .padding(14)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(Color.black.opacity(0.85))
                        .foregroundColor(.green)
                        .cornerRadius(12)
                }
                .padding(16)
                .background(RoundedRectangle(cornerRadius: 16).fill(Color.popupSecondaryGroupedBackground))
            }
            .padding()
        }
    }

    private func copyToClipboard(_ text: String) {
        #if os(iOS)
        UIPasteboard.general.string = text
        #elseif os(macOS)
        NSPasteboard.general.clearContents()
        NSPasteboard.general.setString(text, forType: .string)
        #endif
    }

    private var generatedCode: String {
        return """
        import SwiftUI
        import SwiftUIRatingPopups

        struct ContentView: View {
            @State private var showRating: Bool = false

            var body: some View {
                Button("Trigger Rating") {
                    showRating = true
                }
                .ratingPopup(
                    isPresented: $showRating,
                    style: .\(styleCaseName(for: activeStyle)),
                    config: RatingPopupConfiguration(
                        title: "\(customTitle)",
                        subtitle: "\(customSubtitle)",
                        accentColor: .indigo,
                        appStoreThreshold: \(appStoreThreshold)
                    ),
                    onRate: { rating in
                        print("User gave rating: \\(rating)")
                    },
                    onReviewSubmitted: { result in
                        print("Review summary: \\(result.formattedSummary)")
                    }
                )
            }
        }
        """
    }

    private func styleCaseName(for style: RatingPopupStyle) -> String {
        switch style {
        case .classicStars: return "classicStars"
        case .emojiReaction: return "emojiReaction"
        case .heartPulse: return "heartPulse"
        case .smartAppStoreReview: return "smartAppStoreReview"
        case .minimalBottomSheet: return "minimalBottomSheet"
        case .detailedReview: return "detailedReview"
        case .npsScore: return "npsScore"
        case .confettiDelight: return "confettiDelight"
        case .thumbsQuickSentiment: return "thumbsQuickSentiment"
        case .glassmorphicModern: return "glassmorphicModern"
        case .compactPillToast: return "compactPillToast"
        case .aspectBreakdown: return "aspectBreakdown"
        case .swipeableTinderCard: return "swipeableTinderCard"
        case .milestoneCelebration: return "milestoneCelebration"
        case .bentoGridFeedback: return "bentoGridFeedback"
        case .indieDeveloperStory: return "indieDeveloperStory"
        case .magneticLoveMeter: return "magneticLoveMeter"
        case .communityGoalMilestone: return "communityGoalMilestone"
        case .featureComplimentDelight: return "featureComplimentDelight"
        case .perkUnlockReward: return "perkUnlockReward"
        case .smartNegativeInterceptor: return "smartNegativeInterceptor"
        case .superfanVIPInvite: return "superfanVIPInvite"
        case .streakFlameCelebration: return "streakFlameCelebration"
        case .timeSavedROI: return "timeSavedROI"
        case .hallOfFameBacker: return "hallOfFameBacker"
        case .mysteryDelightChest: return "mysteryDelightChest"
        case .davidVsGoliathIndie: return "davidVsGoliathIndie"
        case .socialProofWall: return "socialProofWall"
        case .roadmapVoteTicket: return "roadmapVoteTicket"
        case .coffeeTipHighFive: return "coffeeTipHighFive"
        }
    }

    // MARK: - Logs Sheet View
    private var eventLogsSheetView: some View {
        NavigationView {
            List {
                if eventLogs.isEmpty {
                    VStack(spacing: 12) {
                        Image(systemName: "tray")
                            .font(.system(size: 40))
                            .foregroundColor(.secondary)
                        Text("No ratings submitted yet.")
                            .font(.system(size: 15))
                            .foregroundColor(.secondary)
                        Text("Tap any popup in the catalog to test ratings and see live callbacks recorded here.")
                            .font(.system(size: 12))
                            .foregroundColor(.secondary)
                            .multilineTextAlignment(.center)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 40)
                    .listRowBackground(Color.clear)
                } else {
                    ForEach(eventLogs) { log in
                        VStack(alignment: .leading, spacing: 6) {
                            HStack {
                                Text(log.style.rawValue)
                                    .font(.system(size: 14, weight: .bold))

                                Spacer()

                                Text(log.sentimentCategory)
                                    .font(.system(size: 11, weight: .semibold))
                                    .padding(.horizontal, 8)
                                    .padding(.vertical, 3)
                                    .background(Color.indigo.opacity(0.12))
                                    .foregroundColor(.indigo)
                                    .cornerRadius(8)
                            }

                            Text(log.formattedSummary)
                                .font(.system(size: 12, design: .monospaced))
                                .foregroundColor(.secondary)

                            Text(log.timestamp.formatted(date: .omitted, time: .standard))
                                .font(.system(size: 10))
                                .foregroundColor(Color.gray)
                        }
                        .padding(.vertical, 4)
                    }
                }
            }
            .navigationTitle("Live Event Callbacks")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Done") { showLogsSheet = false }
                }
                ToolbarItem(placement: .destructiveAction) {
                    if !eventLogs.isEmpty {
                        Button("Clear") { eventLogs.removeAll() }
                    }
                }
            }
        }
    }

    private enum DemoTab: String, CaseIterable {
        case catalog = "All 15 Popups"
        case playground = "Playground"
        case codeGenerator = "Code Generator"

        var icon: String {
            switch self {
            case .catalog: return "square.grid.2x2"
            case .playground: return "slider.horizontal.3"
            case .codeGenerator: return "chevron.left.forwardslash.chevron.right"
            }
        }
    }
}

// SwiftUI Preview Provider
#Preview {
    RatingPopupsDemoView()
}
