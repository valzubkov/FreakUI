//
//  FButton.swift
//  FreakUI
//

import SwiftUI

/// The visual hierarchy of a FreakUI button or menu trigger.
public enum FButtonStyle: CaseIterable, Sendable, Equatable {
    case primary
    case secondary
    case tertiary
    case quaternary
    case outlined
    case outlinedFilled
    case ghost
    case glass
    case glassProminent
}

/// An animation applied to one icon in an `FButton`.
///
/// `.onTap` runs once per activation. `.loading` rotates while its Boolean is
/// true and disables the button until loading ends.
public enum FButtonIconAnimation: Sendable, Equatable {
    case onTap(FButtonIconTapAnimation)
    case loading(Bool)
}

/// A one-shot icon animation triggered when a button is tapped.
public enum FButtonIconTapAnimation: CaseIterable, Sendable, Equatable {
    case bounce
    case rotate
}

/// Applies FreakUI button treatment to arbitrary client content.
///
/// ```swift
/// Label("Preview", systemImage: "eye")
///     .fButtonModifier(
///         style: .outlined,
///         size: .medium,
///         horizontalSizingMode: .fixed(180)
///     )
/// ```
public struct FButtonModifier: ViewModifier {
    @Environment(\.isEnabled) private var isEnabled
    @Environment(\.colorScheme) private var colorScheme

    private let style: FButtonStyle
    private let size: FComponentSize
    private let horizontalSizingMode: FHorizontalSizingMode
    private let customColor: Color?

    /// Creates reusable FreakUI button styling for arbitrary content.
    ///
    /// - Parameters:
    ///   - style: The button surface hierarchy.
    ///   - size: The shared component scale. Defaults to `.medium`.
    ///   - horizontalSizingMode: Controls the complete treated surface width.
    ///   - customColor: An optional accent override; FreakUI resolves readable prominent foregrounds.
    public init(
        style: FButtonStyle,
        size: FComponentSize = .medium,
        horizontalSizingMode: FHorizontalSizingMode = .hugContents,
        customColor: Color? = nil
    ) {
        self.style = style
        self.size = size
        self.horizontalSizingMode = horizontalSizingMode
        self.customColor = customColor
    }

    /// Applies the configured button treatment to modifier content.
    public func body(content: Content) -> some View {
        content
            .padding(.horizontal, size.horizontalPadding)
            .padding(.vertical, size.verticalPadding)
            .fHorizontalSizing(horizontalSizingMode)
            .foregroundStyle(foregroundColor)
            .background(background)
            .clipShape(RoundedRectangle(cornerRadius: size.cornerRadius))
            .overlay {
                RoundedRectangle(cornerRadius: size.cornerRadius)
                    .stroke(borderColor, lineWidth: hasBorder ? 0.8 : 0)
            }
            .opacity(isEnabled ? 1 : 0.6)
    }

    private var accent: Color { customColor ?? .primaryAccent }

    private var background: Color {
        guard isEnabled else {
            return style == .ghost ? .clear : .secondaryBackground
        }

        return switch style {
        case .primary, .glassProminent: accent
        case .secondary, .glass: accent.opacity(0.2)
        case .tertiary: .secondaryBackground
        case .quaternary: .tertiaryBackground
        case .outlined: .primaryBackground
        case .outlinedFilled: accent.opacity(0.1)
        case .ghost: .clear
        }
    }

    private var foregroundColor: Color {
        guard isEnabled else { return .secondaryFont }

        return switch style {
        case .primary, .glassProminent:
            customColor?.fReadableForeground(in: colorScheme) ?? .primaryInvertedFont
        case .secondary, .quaternary, .outlined, .outlinedFilled, .ghost, .glass: accent
        case .tertiary: customColor ?? .primaryFont
        }
    }

    private var borderColor: Color {
        guard isEnabled else { return .clear }
        return switch style {
        case .outlined, .outlinedFilled: accent
        default: .clear
        }
    }

    private var hasBorder: Bool {
        isEnabled && (style == .outlined || style == .outlinedFilled)
    }
}

public extension View {
    /// Applies FreakUI button styling to this view.
    func fButtonModifier(
        style: FButtonStyle,
        size: FComponentSize = .medium,
        horizontalSizingMode: FHorizontalSizingMode = .hugContents,
        customColor: Color? = nil
    ) -> some View {
        modifier(
            FButtonModifier(
                style: style,
                size: size,
                horizontalSizingMode: horizontalSizingMode,
                customColor: customColor
            )
        )
    }
}

/// A non-interactive FreakUI button label for custom client composition.
public struct FButtonLabel: View {
    private let style: FButtonStyle
    private let size: FComponentSize
    private let horizontalSizingMode: FHorizontalSizingMode
    private let title: String?
    private let leftIcon: String?
    private let rightIcon: String?
    private let customColor: Color?
    private let accessibilityLabel: String?

    /// Creates a non-interactive button-shaped label.
    ///
    /// Supply at least one of `title`, `leftIcon`, or `rightIcon`. Icon-only
    /// labels require `accessibilityLabel`.
    public init(
        style: FButtonStyle = .primary,
        size: FComponentSize = .medium,
        horizontalSizingMode: FHorizontalSizingMode = .hugContents,
        title: String? = nil,
        leftIcon: String? = nil,
        rightIcon: String? = nil,
        customColor: Color? = nil,
        accessibilityLabel: String? = nil
    ) {
        assert(title != nil || leftIcon != nil || rightIcon != nil, "FButtonLabel requires a title or icon.")
        assert(title != nil || accessibilityLabel != nil, "Icon-only FButtonLabel requires an accessibility label.")
        self.style = style
        self.size = size
        self.horizontalSizingMode = horizontalSizingMode
        self.title = title
        self.leftIcon = leftIcon
        self.rightIcon = rightIcon
        self.customColor = customColor
        self.accessibilityLabel = accessibilityLabel
    }

    public var body: some View {
        labelContent
            .fButtonModifier(
                style: style,
                size: size,
                horizontalSizingMode: horizontalSizingMode,
                customColor: customColor
            )
            .accessibilityElement(children: .ignore)
            .accessibilityLabel(accessibilityLabel ?? title ?? "")
    }

    private var labelContent: some View {
        HStack(spacing: size.compactGap) {
            if let leftIcon {
                Image(systemName: leftIcon).font(size.iconFont)
            }
            if let title {
                Text(title).font(size.emphasizedBodyFont)
            }
            if let rightIcon {
                Image(systemName: rightIcon).font(size.iconFont)
            }
        }
    }
}

/// A FreakUI button with optional independent left and right icon animations.
public struct FButton: View {
    private let style: FButtonStyle
    private let size: FComponentSize
    private let horizontalSizingMode: FHorizontalSizingMode
    private let title: String?
    private let leftIcon: String?
    private let rightIcon: String?
    private let leftIconAnimation: FButtonIconAnimation?
    private let rightIconAnimation: FButtonIconAnimation?
    private let customColor: Color?
    private let accessibilityLabel: String?
    private let haptic: FHapticImpact?
    private let action: @MainActor () -> Void

    @State private var tapTrigger = 0

    /// Creates an interactive FreakUI button.
    ///
    /// Supply at least one of `title`, `leftIcon`, or `rightIcon`. Icon-only
    /// buttons require `accessibilityLabel`. Loading icon animation disables
    /// the complete button while active.
    public init(
        style: FButtonStyle = .primary,
        size: FComponentSize = .medium,
        horizontalSizingMode: FHorizontalSizingMode = .hugContents,
        title: String? = nil,
        leftIcon: String? = nil,
        rightIcon: String? = nil,
        leftIconAnimation: FButtonIconAnimation? = nil,
        rightIconAnimation: FButtonIconAnimation? = nil,
        customColor: Color? = nil,
        accessibilityLabel: String? = nil,
        haptic: FHapticImpact? = nil,
        action: @escaping @MainActor () -> Void
    ) {
        assert(title != nil || leftIcon != nil || rightIcon != nil, "FButton requires a title or icon.")
        assert(title != nil || accessibilityLabel != nil, "Icon-only FButton requires an accessibility label.")
        assert(leftIcon != nil || leftIconAnimation == nil, "Left icon animation requires a left icon.")
        assert(rightIcon != nil || rightIconAnimation == nil, "Right icon animation requires a right icon.")
        self.style = style
        self.size = size
        self.horizontalSizingMode = horizontalSizingMode
        self.title = title
        self.leftIcon = leftIcon
        self.rightIcon = rightIcon
        self.leftIconAnimation = leftIconAnimation
        self.rightIconAnimation = rightIconAnimation
        self.customColor = customColor
        self.accessibilityLabel = accessibilityLabel
        self.haptic = haptic
        self.action = action
    }

    public var body: some View {
        styledButton
            .disabled(isLoading)
            .accessibilityLabel(accessibilityLabel ?? title ?? "")
            .accessibilityValue(isLoading ? "Loading" : "")
    }

    @ViewBuilder
    private var styledButton: some View {
        switch style {
        case .glass:
            if #available(iOS 26.0, macOS 26.0, *) {
                button(appliesSurface: false, fallbackStyle: .glass)
                    .buttonStyle(.glass)
                    .tint(customColor ?? .primaryAccent)
            } else {
                button(appliesSurface: true, fallbackStyle: .secondary)
                    .buttonStyle(.plain)
            }
        case .glassProminent:
            if #available(iOS 26.0, macOS 26.0, *) {
                button(appliesSurface: false, fallbackStyle: .glassProminent)
                    .buttonStyle(.glassProminent)
                    .tint(customColor ?? .primaryAccent)
            } else {
                button(appliesSurface: true, fallbackStyle: .primary)
                    .buttonStyle(.plain)
            }
        default:
            button(appliesSurface: true, fallbackStyle: style)
                .buttonStyle(.plain)
        }
    }

    private func button(appliesSurface: Bool, fallbackStyle: FButtonStyle) -> some View {
        Button {
            tapTrigger &+= 1
            if let haptic { FHapticManager.shared.play(haptic) }
            action()
        } label: {
            HStack(spacing: size.compactGap) {
                if let leftIcon {
                    FButtonAnimatedIcon(
                        icon: leftIcon,
                        animation: leftIconAnimation,
                        tapTrigger: tapTrigger,
                        font: size.iconFont
                    )
                }
                if let title {
                    Text(title).font(size.emphasizedBodyFont)
                }
                if let rightIcon {
                    FButtonAnimatedIcon(
                        icon: rightIcon,
                        animation: rightIconAnimation,
                        tapTrigger: tapTrigger,
                        font: size.iconFont
                    )
                }
            }
            .modifier(
                FConditionalButtonSurface(
                    appliesSurface: appliesSurface,
                    style: fallbackStyle,
                    size: size,
                    horizontalSizingMode: horizontalSizingMode,
                    customColor: customColor
                )
            )
            .fMinimumHitTarget()
        }
    }

    private var isLoading: Bool {
        [leftIconAnimation, rightIconAnimation].contains { animation in
            if case let .loading(active) = animation { return active }
            return false
        }
    }
}

private struct FConditionalButtonSurface: ViewModifier {
    let appliesSurface: Bool
    let style: FButtonStyle
    let size: FComponentSize
    let horizontalSizingMode: FHorizontalSizingMode
    let customColor: Color?

    @ViewBuilder
    func body(content: Content) -> some View {
        if appliesSurface {
            content.fButtonModifier(
                style: style,
                size: size,
                horizontalSizingMode: horizontalSizingMode,
                customColor: customColor
            )
        } else {
            content
                .padding(.horizontal, size.horizontalPadding)
                .padding(.vertical, size.verticalPadding)
                .fHorizontalSizing(horizontalSizingMode)
        }
    }
}

private struct FButtonAnimatedIcon: View {
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    let icon: String
    let animation: FButtonIconAnimation?
    let tapTrigger: Int
    let font: Font

    var body: some View {
        switch animation {
        case .onTap(.bounce) where !reduceMotion:
            Image(systemName: icon)
                .font(font)
                .symbolEffect(.bounce, value: tapTrigger)
        case .onTap(.rotate) where !reduceMotion:
            Image(systemName: icon)
                .font(font)
                .rotationEffect(.degrees(Double(tapTrigger) * 360))
                .animation(.easeInOut(duration: 0.35), value: tapTrigger)
        case let .loading(active) where !reduceMotion:
            Image(systemName: icon)
                .font(font)
                .rotationEffect(.degrees(active ? 360 : 0))
                .animation(
                    active ? .linear(duration: 1).repeatForever(autoreverses: false) : .default,
                    value: active
                )
        default:
            Image(systemName: icon).font(font)
        }
    }
}
