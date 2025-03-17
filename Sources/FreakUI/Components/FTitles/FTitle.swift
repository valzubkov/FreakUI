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

public enum FTitleLabelColor {
    case primaryFont
    case primaryAccent
    case secondaryFont
}

public struct FTitle: View {
    private let style: FTitleStyle
    private let type: FTitleType
    private let size: FTitleSize
    private let uppercased: Bool
    private let color: FTitleLabelColor
    private let label: String
    
    public init(
        style: FTitleStyle,
        type: FTitleType,
        size: FTitleSize,
        uppercased: Bool,
        color: FTitleLabelColor,
        label: String
    ) {
        self.style = style
        self.type = type
        self.size = size
        self.uppercased = uppercased
        self.color = color
        self.label = label
    }
    
    private func getLabelFont() -> Font {
        switch style {
        case .title:
            switch size {
            case .small:
                return .titleSM
            case .medium:
                return .titleMD
            case .large:
                return .titleLG
            }
        case .subtitle:
            switch size {
            case .small:
                return .subtitleSM
            case .medium:
                return .subtitleMD
            case .large:
                return .subtitleLG
            }
        case .label:
            switch size {
            case .small:
                return .labelSM
            case .medium:
                return .labelMD
            case .large:
                return .labelLG
            }
        }
    }
    
    private func getIconFont() -> Font {
        switch size {
        case .small:
            return .bodySM
        case .medium:
            return .bodyMD
        case .large:
            return .bodyLG
        }
    }
    
    private func getLabelColor() -> Color {
        switch color {
        case .primaryFont:
            return .primaryFont
        case .primaryAccent:
            return .primaryAccent
        case .secondaryFont:
            return .secondaryFont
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
                        .foregroundColor(getLabelColor())
                        .multilineTextAlignment(.leading)
                    Spacer()
                }
            } else {
                HStack(alignment: .firstTextBaseline) {
                    Text(label)
                        .font(getLabelFont())
                        .foregroundColor(getLabelColor())
                        .multilineTextAlignment(.leading)
                    Spacer()
                }
            }
        case .withNavigation:
            if uppercased {
                HStack(alignment: .center, spacing: 8) {
                    Text(label.uppercased())
                        .font(getLabelFont())
                        .foregroundColor(getLabelColor())
                        .multilineTextAlignment(.leading)
                    Image(systemName: "chevron.right")
                        .font(getIconFont())
                        .foregroundColor(.secondaryFont)
                    Spacer()
                }
            } else {
                HStack(alignment: .center, spacing: 8) {
                    Text(label)
                        .font(getLabelFont())
                        .foregroundColor(getLabelColor())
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
