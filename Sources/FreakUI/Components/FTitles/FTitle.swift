//
//  FTitle.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 16.02.2025.
//

import SwiftUI

public enum FTitleStyle {
    case title
    case subtitle
    case label
}

public enum FTitleType {
    case plain
    case withNavigation
}

public enum FTitleSize {
    case large
    case medium
    case small
}

/// Title with 2 types and 9 appearances
///
/// ``FTitleStyle``
///
/// ``FTitleType``
///
/// ``FTitleSize``
///
/// > Tip:
/// If you choose `.withNavigation` type of `FTitleType`, wrap `FTitle` with `Button` to apply navigation logic.
///
/// ```swift
/// FTitle(
///    style: .title,
///    type: .plain,
///    size: .medium,
///    uppercased: false,
///    label: "Title",
///    labelColor: .primaryFont
/// )
///```
public struct FTitle: View {
    private let style: FTitleStyle
    private let type: FTitleType
    private let size: FTitleSize
    private let uppercased: Bool
    private let label: String
    private let labelColor: Color
    
    public init(
        style: FTitleStyle,
        type: FTitleType,
        size: FTitleSize,
        uppercased: Bool,
        label: String,
        labelColor: Color
    ) {
        self.style = style
        self.type = type
        self.size = size
        self.uppercased = uppercased
        self.label = label
        self.labelColor = labelColor
    }
    
    private func getLabelFont() -> Font {
        switch style {
        case .title:
            switch size {
            case .small:
                return .titleS(weight: .semibold)
            case .medium:
                return .titleM(weight: .semibold)
            case .large:
                return .titleL(weight: .bold)
            }
        case .subtitle:
            switch size {
            case .small:
                return .subtitleS(weight: .regular)
            case .medium:
                return .subtitleM(weight: .medium)
            case .large:
                return .subtitleL(weight: .semibold)
            }
        case .label:
            switch size {
            case .small:
                return .labelS(weight: .regular)
            case .medium:
                return .labelM(weight: .regular)
            case .large:
                return .labelL(weight: .medium)
            }
        }
    }
    
    private func getIconFont() -> Font {
        switch size {
        case .small:
            return .icon3XS(weight: .regular)
        case .medium:
            return .icon2XS(weight: .regular)
        case .large:
            return .icon2XS(weight: .medium)
        }
    }
    
    private func getChevronPadding() -> CGFloat {
        switch size {
        case .small:
            return .padding2XS
        case .medium:
            return .paddingXS
        case .large:
            return .paddingS
        }
    }
    
    @ViewBuilder
    private var placement: some View {
        switch type {
        case .plain:
            if uppercased {
                HStack(alignment: .firstTextBaseline) {
                    Text(label.uppercased())
                        .font(getLabelFont())
                        .foregroundColor(labelColor)
                        .multilineTextAlignment(.leading)
                    Spacer()
                }
            } else {
                HStack(alignment: .firstTextBaseline) {
                    Text(label)
                        .font(getLabelFont())
                        .foregroundColor(labelColor)
                        .multilineTextAlignment(.leading)
                    Spacer()
                }
            }
        case .withNavigation:
            if uppercased {
                HStack(alignment: .center, spacing: getChevronPadding()) {
                    Text(label.uppercased())
                        .font(getLabelFont())
                        .foregroundColor(labelColor)
                        .multilineTextAlignment(.leading)
                    Image(systemName: "chevron.right")
                        .font(getIconFont())
                        .foregroundColor(.secondaryFont)
                    Spacer()
                }
            } else {
                HStack(alignment: .center, spacing: getChevronPadding()) {
                    Text(label)
                        .font(getLabelFont())
                        .foregroundColor(labelColor)
                        .multilineTextAlignment(.leading)
                    Image(systemName: "chevron.right")
                        .font(getIconFont())
                        .foregroundColor(.secondaryFont)
                    Spacer()
                }
            }
        }
    }
    
    public var body: some View {
        VStack {
            placement
        }
    }
}
