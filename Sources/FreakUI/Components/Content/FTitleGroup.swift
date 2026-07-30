//
//  FTitleGroup.swift
//  FreakUI
//

import SwiftUI

/// A required title and subtitle with one shared interaction target.
public struct FTitleGroup: View {
    private let title: String
    private let subtitle: String
    private let size: FComponentSize
    private let titleUppercased: Bool
    private let subtitleUppercased: Bool
    private let titleLineLimit: Int?
    private let subtitleLineLimit: Int?
    private let horizontalSizingMode: FHorizontalSizingMode
    private let contentAlignment: FContentAlignment
    private let interaction: FInteraction
    private let titleColor: Color
    private let subtitleColor: Color
    private let chevronColor: Color

    /// Creates a title-and-subtitle hierarchy with one optional interaction target.
    public init(
        title: String,
        subtitle: String,
        size: FComponentSize = .medium,
        titleUppercased: Bool = false,
        subtitleUppercased: Bool = false,
        titleLineLimit: Int? = nil,
        subtitleLineLimit: Int? = nil,
        horizontalSizingMode: FHorizontalSizingMode = .fillContainer,
        contentAlignment: FContentAlignment = .left,
        interaction: FInteraction = .none,
        titleColor: Color = .primaryFont,
        subtitleColor: Color = .secondaryFont,
        chevronColor: Color = .secondaryFont
    ) {
        self.title = title
        self.subtitle = subtitle
        self.size = size
        self.titleUppercased = titleUppercased
        self.subtitleUppercased = subtitleUppercased
        self.titleLineLimit = titleLineLimit
        self.subtitleLineLimit = subtitleLineLimit
        self.horizontalSizingMode = horizontalSizingMode
        self.contentAlignment = contentAlignment
        self.interaction = interaction
        self.titleColor = titleColor
        self.subtitleColor = subtitleColor
        self.chevronColor = chevronColor
    }

    public var body: some View {
        FInteractiveContent(interaction: interaction) {
            VStack(alignment: contentAlignment.horizontalAlignment, spacing: size.compactGap) {
                HStack(spacing: size.compactGap) {
                    Text(titleUppercased ? title.uppercased() : title)
                        .font(FTitleStyle.title.font(size: size))
                        .foregroundStyle(titleColor)
                        .lineLimit(titleLineLimit)
                    if interaction.showsNavigationAffordance {
                        Image(systemName: "chevron.right")
                            .font(size.iconFont)
                            .foregroundStyle(chevronColor)
                            .accessibilityHidden(true)
                    }
                }
                Text(subtitleUppercased ? subtitle.uppercased() : subtitle)
                    .font(FTitleStyle.subtitle.font(size: size.smaller))
                    .foregroundStyle(subtitleColor)
                    .lineLimit(subtitleLineLimit)
            }
            .contentShape(Rectangle())
            .fHorizontalSizing(horizontalSizingMode, alignment: contentAlignment.alignment)
        }
        .accessibilityElement(children: .combine)
    }
}
