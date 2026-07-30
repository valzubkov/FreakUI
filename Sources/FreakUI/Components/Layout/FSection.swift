//
//  FSection.swift
//  FreakUI
//

import SwiftUI

/// Selects title, title-and-subtitle, or compact label section hierarchy.
public enum FSectionHeading: Sendable {
    case title(String)
    case titleAndSubtitle(title: String, subtitle: String)
    case label(String)
}

/// Groups an interface heading with unrestricted content.
public struct FSection<Content: View>: View {
    private let heading: FSectionHeading?
    private let headingSize: FComponentSize
    private let interaction: FInteraction
    private let contentSpacing: CGFloat?
    private let content: Content

    /// Creates a vertical section with one semantic heading and unrestricted content.
    public init(
        heading: FSectionHeading,
        headingSize: FComponentSize = .medium,
        interaction: FInteraction = .none,
        contentSpacing: CGFloat? = nil,
        @ViewBuilder content: () -> Content
    ) {
        self.heading = heading
        self.headingSize = headingSize
        self.interaction = interaction
        self.contentSpacing = contentSpacing
        self.content = content()
    }

    public var body: some View {
        if let heading {
            VStack(alignment: .leading, spacing: contentSpacing ?? heading.defaultSpacing(size: headingSize)) {
                FSectionHeadingView(heading: heading, size: headingSize, interaction: interaction)
                content
            }
        } else {
            content
        }
    }
}

public extension FSection {
    /// Creates a data-driven horizontal section with FreakUI-owned item sizing and snapping.
    ///
    /// Place the section in a full-width parent without outer horizontal padding.
    /// `fullyVisibleItems` controls how many complete items fit before FreakUI
    /// reveals the standard preview of the following item.
    ///
    /// ```swift
    /// FSection(
    ///     cards,
    ///     heading: .title("Highlights"),
    ///     fullyVisibleItems: 2
    /// ) { card in
    ///     FContainer(appearance: .elevated) {
    ///         Text(card.title)
    ///     }
    /// }
    /// ```
    init<Data, ItemContent>(
        _ data: Data,
        heading: FSectionHeading,
        headingSize: FComponentSize = .medium,
        interaction: FInteraction = .none,
        contentSpacing: CGFloat? = nil,
        fullyVisibleItems: Int = 1,
        @ViewBuilder itemContent: @escaping (Data.Element) -> ItemContent
    ) where
        Content == FHorizontalSectionContent<Data, ItemContent>,
        Data: RandomAccessCollection,
        Data.Element: Identifiable,
        ItemContent: View
    {
        assert(fullyVisibleItems > 0, "FSection fullyVisibleItems must be positive.")
        self.heading = nil
        self.headingSize = headingSize
        self.interaction = interaction
        self.contentSpacing = contentSpacing
        self.content = FHorizontalSectionContent(
            data: data,
            heading: heading,
            headingSize: headingSize,
            interaction: interaction,
            contentSpacing: contentSpacing,
            fullyVisibleItems: max(1, fullyVisibleItems),
            itemContent: itemContent
        )
    }
}

/// The inferred content type produced by the data-driven `FSection` initializer.
public struct FHorizontalSectionContent<Data, ItemContent>: View
where Data: RandomAccessCollection, Data.Element: Identifiable, ItemContent: View {
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    let data: Data
    let heading: FSectionHeading
    let headingSize: FComponentSize
    let interaction: FInteraction
    let contentSpacing: CGFloat?
    let fullyVisibleItems: Int
    let itemContent: (Data.Element) -> ItemContent

    public var body: some View {
        let shouldReduceMotion = reduceMotion

        if !data.isEmpty {
            VStack(
                alignment: .leading,
                spacing: visibleSpacing - shadowClearance
            ) {
                FSectionHeadingView(heading: heading, size: headingSize, interaction: interaction)
                    .padding(.horizontal, pageMargin)

                ScrollView(.horizontal) {
                    LazyHStack(spacing: itemSpacing) {
                        ForEach(data) { item in
                            itemContent(item)
                                .containerRelativeFrame(
                                    .horizontal,
                                    count: fullyVisibleItems,
                                    span: 1,
                                    spacing: itemSpacing
                                )
                                .scrollTransition(.interactive, axis: .horizontal) { content, phase in
                                    content.scaleEffect(
                                        x: 1,
                                        y: shouldReduceMotion || phase.isIdentity ? 1 : 0.9
                                    )
                                }
                        }
                    }
                    .padding(.vertical, shadowClearance)
                    .scrollTargetLayout()
                }
                .contentMargins(.horizontal, pageMargin, for: .scrollContent)
                .scrollIndicators(.hidden)
                .scrollTargetBehavior(.viewAligned)
                .scrollClipDisabled()
            }
            .padding(.bottom, -shadowClearance)
        }
    }

    private var pageMargin: CGFloat { .paddingStandard }
    private var itemSpacing: CGFloat { min(.paddingS, pageMargin - 1) }
    private var shadowClearance: CGFloat { FSurfaceElevation.maximumBuiltInClearance }
    private var visibleSpacing: CGFloat { contentSpacing ?? heading.defaultSpacing(size: headingSize) }
}

private struct FSectionHeadingView: View {
    let heading: FSectionHeading
    let size: FComponentSize
    let interaction: FInteraction

    var body: some View {
        switch heading {
        case let .title(title):
            FTitle(title, style: .title, size: size, interaction: interaction)
        case let .titleAndSubtitle(title, subtitle):
            FTitleGroup(title: title, subtitle: subtitle, size: size, interaction: interaction)
        case let .label(label):
            FTitle(
                label,
                style: .label,
                size: size,
                uppercased: true,
                interaction: interaction,
                labelColor: .primaryFont
            )
        }
    }
}

private extension FSectionHeading {
    @MainActor
    func defaultSpacing(size: FComponentSize) -> CGFloat {
        switch self {
        case .title: size.verticalPadding
        case .titleAndSubtitle: size.horizontalPadding
        case .label: size.compactGap
        }
    }
}
