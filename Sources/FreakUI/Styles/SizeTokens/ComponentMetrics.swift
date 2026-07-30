//
//  ComponentMetrics.swift
//  FreakUI
//

import SwiftUI

@MainActor
extension FComponentSize {
    var bodyFont: Font {
        switch self {
        case .extraExtraSmall: .bodyXS()
        case .extraSmall: .bodyS()
        case .small: .bodyM()
        case .medium: .bodyL()
        case .large: .bodyXL()
        case .extraLarge: .body2XL()
        case .extraExtraLarge: .body3XL()
        }
    }

    var emphasizedBodyFont: Font {
        switch self {
        case .extraExtraSmall: .bodyXS(weight: .semibold)
        case .extraSmall: .bodyS(weight: .semibold)
        case .small: .bodyM(weight: .semibold)
        case .medium: .bodyL(weight: .semibold)
        case .large: .bodyXL(weight: .semibold)
        case .extraLarge: .body2XL(weight: .semibold)
        case .extraExtraLarge: .body3XL(weight: .semibold)
        }
    }

    var titleFont: Font {
        switch self {
        case .extraExtraSmall: .title3XS()
        case .extraSmall: .title2XS()
        case .small: .titleXS()
        case .medium: .titleS()
        case .large: .titleM()
        case .extraLarge: .titleL()
        case .extraExtraLarge: .titleXL()
        }
    }

    var labelFont: Font {
        switch self {
        case .extraExtraSmall: .labelXS()
        case .extraSmall: .labelS()
        case .small: .labelM()
        case .medium: .labelL()
        case .large: .labelXL()
        case .extraLarge: .label2XL()
        case .extraExtraLarge: .label3XL()
        }
    }

    var captionFont: Font {
        switch self {
        case .extraExtraSmall: .captionXS()
        case .extraSmall: .captionS()
        case .small: .captionM()
        case .medium: .captionL()
        case .large: .captionXL()
        case .extraLarge: .caption2XL()
        case .extraExtraLarge: .caption3XL()
        }
    }

    var numberFont: Font {
        switch self {
        case .extraExtraSmall: .numberXS()
        case .extraSmall: .numberS()
        case .small: .numberM()
        case .medium: .numberL()
        case .large: .numberXL()
        case .extraLarge: .number2XL()
        case .extraExtraLarge: .number3XL()
        }
    }

    var iconFont: Font {
        switch self {
        case .extraExtraSmall: .icon3XS()
        case .extraSmall: .icon2XS()
        case .small: .iconXS()
        case .medium: .iconS()
        case .large: .iconM()
        case .extraLarge: .iconL()
        case .extraExtraLarge: .iconXL()
        }
    }

    var compactGap: CGFloat {
        switch self {
        case .extraExtraSmall: .paddingFixed1
        case .extraSmall: .padding4XS
        case .small: .padding3XS
        case .medium: .padding2XS
        case .large: .paddingXS
        case .extraLarge: .paddingS
        case .extraExtraLarge: .paddingM
        }
    }

    var horizontalPadding: CGFloat {
        switch self {
        case .extraExtraSmall: .padding3XS
        case .extraSmall: .padding2XS
        case .small: .paddingXS
        case .medium: .paddingM
        case .large: .paddingL
        case .extraLarge: .paddingXL
        case .extraExtraLarge: .padding2XL
        }
    }

    var verticalPadding: CGFloat {
        switch self {
        case .extraExtraSmall: .padding4XS
        case .extraSmall: .padding3XS
        case .small: .padding2XS
        case .medium: .paddingXS
        case .large: .paddingS
        case .extraLarge: .paddingM
        case .extraExtraLarge: .paddingL
        }
    }

    var cornerRadius: CGFloat {
        switch self {
        case .extraExtraSmall: .radius4XS
        case .extraSmall: .radius3XS
        case .small: .radius2XS
        case .medium: .radiusXS
        case .large: .radiusS
        case .extraLarge: .radiusM
        case .extraExtraLarge: .radiusL
        }
    }

    var controlHeight: CGFloat {
        switch self {
        case .extraExtraSmall: .height2XS
        case .extraSmall: .heightXS
        case .small: .heightS
        case .medium: .heightM
        case .large: .heightL
        case .extraLarge: .heightXL
        case .extraExtraLarge: .height2XL
        }
    }
}
