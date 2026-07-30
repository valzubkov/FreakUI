//
//  FEmptyView.swift
//  FreakUI
//

import SwiftUI

/// A complete empty state with an optional, separately interactive action button.
public struct FEmptyView: View {
    private let title: String
    private let subtitle: String?
    private let icon: String?
    private let size: FComponentSize
    private let horizontalSizingMode: FHorizontalSizingMode
    private let verticalSizingMode: FVerticalSizingMode
    private let contentAlignment: FContentAlignment
    private let appearance: FSurfaceAppearance?
    private let titleColor: Color
    private let subtitleColor: Color
    private let iconColor: Color
    private let actionTitle: String?
    private let actionStyle: FButtonStyle
    private let actionLeftIcon: String?
    private let actionRightIcon: String?
    private let actionHaptic: FHapticImpact?
    private let action: (@MainActor () -> Void)?

    /// Creates a display-only empty state without an action control.
    public init(
        title: String,
        subtitle: String? = nil,
        icon: String? = nil,
        size: FComponentSize = .medium,
        horizontalSizingMode: FHorizontalSizingMode = .fillContainer,
        verticalSizingMode: FVerticalSizingMode = .hugContents,
        contentAlignment: FContentAlignment = .center,
        appearance: FSurfaceAppearance? = nil,
        titleColor: Color = .primaryFont,
        subtitleColor: Color = .secondaryFont,
        iconColor: Color = .primaryFont.opacity(0.2)
    ) {
        self.init(
            title: title,
            subtitle: subtitle,
            icon: icon,
            size: size,
            horizontalSizingMode: horizontalSizingMode,
            verticalSizingMode: verticalSizingMode,
            contentAlignment: contentAlignment,
            appearance: appearance,
            titleColor: titleColor,
            subtitleColor: subtitleColor,
            iconColor: iconColor,
            actionTitle: nil,
            actionStyle: .primary,
            actionLeftIcon: nil,
            actionRightIcon: nil,
            actionHaptic: nil,
            action: nil,
            internalConfiguration: ()
        )
    }

    /// Creates an empty state with a required, separately interactive action.
    public init(
        title: String,
        subtitle: String? = nil,
        icon: String? = nil,
        size: FComponentSize = .medium,
        horizontalSizingMode: FHorizontalSizingMode = .fillContainer,
        verticalSizingMode: FVerticalSizingMode = .hugContents,
        contentAlignment: FContentAlignment = .center,
        appearance: FSurfaceAppearance? = nil,
        titleColor: Color = .primaryFont,
        subtitleColor: Color = .secondaryFont,
        iconColor: Color = .primaryFont.opacity(0.2),
        actionTitle: String,
        actionStyle: FButtonStyle = .primary,
        actionLeftIcon: String? = nil,
        actionRightIcon: String? = nil,
        actionHaptic: FHapticImpact? = nil,
        action: @escaping @MainActor () -> Void
    ) {
        self.init(
            title: title,
            subtitle: subtitle,
            icon: icon,
            size: size,
            horizontalSizingMode: horizontalSizingMode,
            verticalSizingMode: verticalSizingMode,
            contentAlignment: contentAlignment,
            appearance: appearance,
            titleColor: titleColor,
            subtitleColor: subtitleColor,
            iconColor: iconColor,
            actionTitle: actionTitle,
            actionStyle: actionStyle,
            actionLeftIcon: actionLeftIcon,
            actionRightIcon: actionRightIcon,
            actionHaptic: actionHaptic,
            action: action,
            internalConfiguration: ()
        )
    }

    private init(
        title: String,
        subtitle: String?,
        icon: String?,
        size: FComponentSize,
        horizontalSizingMode: FHorizontalSizingMode,
        verticalSizingMode: FVerticalSizingMode,
        contentAlignment: FContentAlignment,
        appearance: FSurfaceAppearance?,
        titleColor: Color,
        subtitleColor: Color,
        iconColor: Color,
        actionTitle: String?,
        actionStyle: FButtonStyle,
        actionLeftIcon: String?,
        actionRightIcon: String?,
        actionHaptic: FHapticImpact?,
        action: (@MainActor () -> Void)?,
        internalConfiguration: Void
    ) {
        _ = internalConfiguration
        self.title = title
        self.subtitle = subtitle
        self.icon = icon
        self.size = size
        self.horizontalSizingMode = horizontalSizingMode
        self.verticalSizingMode = verticalSizingMode
        self.contentAlignment = contentAlignment
        self.appearance = appearance
        self.titleColor = titleColor
        self.subtitleColor = subtitleColor
        self.iconColor = iconColor
        self.actionTitle = actionTitle
        self.actionStyle = actionStyle
        self.actionLeftIcon = actionLeftIcon
        self.actionRightIcon = actionRightIcon
        self.actionHaptic = actionHaptic
        self.action = action
    }

    public var body: some View {
        VStack(alignment: contentAlignment.horizontalAlignment, spacing: size.verticalPadding) {
            if let icon {
                Image(systemName: icon)
                    .font(size.emptyIconFont)
                    .foregroundStyle(iconColor)
                    .accessibilityHidden(true)
            }

            VStack(alignment: contentAlignment.horizontalAlignment, spacing: size.compactGap) {
                Text(title)
                    .font(size.titleFont)
                    .foregroundStyle(titleColor)
                if let subtitle {
                    Text(subtitle)
                        .font(size.bodyFont)
                        .foregroundStyle(subtitleColor)
                }
            }
            .accessibilityElement(children: .combine)

            if let actionTitle, let action {
                FButton(
                    style: actionStyle,
                    size: size,
                    title: actionTitle,
                    leftIcon: actionLeftIcon,
                    rightIcon: actionRightIcon,
                    haptic: actionHaptic,
                    action: action
                )
            }
        }
        .multilineTextAlignment(contentAlignment.textAlignment)
        .padding(.horizontal, size.horizontalPadding)
        .padding(.vertical, size.verticalPadding)
        .fOptionalSurface(
            appearance,
            size: size,
            addsPadding: false,
            horizontalSizingMode: horizontalSizingMode,
            verticalSizingMode: verticalSizingMode,
            alignment: Alignment(horizontal: contentAlignment.horizontalAlignment, vertical: .center)
        )
    }
}

@MainActor
private extension FComponentSize {
    var emptyIconFont: Font {
        switch self {
        case .extraExtraSmall: .iconS()
        case .extraSmall: .iconM()
        case .small: .iconL()
        case .medium: .iconXL()
        case .large: .icon2XL()
        case .extraLarge: .icon3XL()
        case .extraExtraLarge: .icon4XL()
        }
    }
}

private extension FContentAlignment {
    var textAlignment: TextAlignment {
        switch self {
        case .left: .leading
        case .center: .center
        case .right: .trailing
        }
    }
}
