//
//  FreakNativeTypography_iOS.swift
//  FreakUI
//

#if os(iOS)

import UIKit

/// Applies the configured FreakUI text family to native iOS bar text while
/// preserving UIKit navigation, tab behavior, materials, and SF Symbols.
@MainActor
enum FreakNativeTypography {
    static func configure() {
        configureNavigationBar()
        configureTabBar()
    }

    static func navigationBarAppearance(
        foregroundColor: UIColor,
        withSeparator: Bool
    ) -> UINavigationBarAppearance {
        let appearance = UINavigationBarAppearance()
        appearance.configureWithTransparentBackground()
        applyNavigationTypography(
            to: appearance,
            foregroundColor: foregroundColor
        )
        appearance.shadowColor = withSeparator ? .separator : .clear
        return appearance
    }

    private static func configureNavigationBar() {
        let appearance = UINavigationBarAppearance()
        appearance.configureWithDefaultBackground()
        applyNavigationTypography(to: appearance)

        let navigationBar = UINavigationBar.appearance()
        navigationBar.standardAppearance = appearance
        navigationBar.compactAppearance = appearance
        navigationBar.scrollEdgeAppearance = appearance
        navigationBar.compactScrollEdgeAppearance = appearance
    }

    private static func applyNavigationTypography(
        to appearance: UINavigationBarAppearance,
        foregroundColor: UIColor? = nil
    ) {
        var titleTextAttributes: [NSAttributedString.Key: Any] = [
            .font: FreakFontResolver.navigationInlineTitleFont()
        ]
        var largeTitleTextAttributes: [NSAttributedString.Key: Any] = [
            .font: FreakFontResolver.navigationLargeTitleFont()
        ]

        if let foregroundColor {
            titleTextAttributes[.foregroundColor] = foregroundColor
            largeTitleTextAttributes[.foregroundColor] = foregroundColor
        }

        appearance.titleTextAttributes = titleTextAttributes
        appearance.largeTitleTextAttributes = largeTitleTextAttributes

        let buttonFont = FreakFontResolver.navigationButtonFont()
        apply(buttonFont, to: appearance.buttonAppearance)
        apply(buttonFont, to: appearance.backButtonAppearance)

        if #available(iOS 26.0, *) {
            apply(buttonFont, to: appearance.prominentButtonAppearance)
        } else {
            apply(buttonFont, to: appearance.doneButtonAppearance)
        }
    }

    private static func apply(
        _ font: UIFont,
        to appearance: UIBarButtonItemAppearance
    ) {
        let states = [
            appearance.normal,
            appearance.highlighted,
            appearance.disabled,
            appearance.focused
        ]

        states.forEach { state in
            var attributes = state.titleTextAttributes
            attributes[.font] = font
            state.titleTextAttributes = attributes
        }
    }

    private static func configureTabBar() {
        let appearance = UITabBarAppearance()
        appearance.configureWithDefaultBackground()

        apply(
            FreakFontResolver.tabBarStackedTitleFont(),
            to: appearance.stackedLayoutAppearance
        )
        apply(
            FreakFontResolver.tabBarInlineTitleFont(),
            to: appearance.inlineLayoutAppearance
        )
        apply(
            FreakFontResolver.tabBarInlineTitleFont(),
            to: appearance.compactInlineLayoutAppearance
        )

        let tabBar = UITabBar.appearance()
        tabBar.standardAppearance = appearance
        tabBar.scrollEdgeAppearance = appearance
    }

    private static func apply(
        _ font: UIFont,
        to appearance: UITabBarItemAppearance
    ) {
        let states = [
            appearance.normal,
            appearance.selected,
            appearance.disabled,
            appearance.focused
        ]

        states.forEach { state in
            var attributes = state.titleTextAttributes
            attributes[.font] = font
            state.titleTextAttributes = attributes
        }
    }
}

#endif
