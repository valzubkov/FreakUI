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
    static func configure(
        navigationForegroundColor: UIColor,
        navigationTintColor: UIColor?
    ) {
        configureNavigationBar(
            foregroundColor: navigationForegroundColor,
            tintColor: navigationTintColor
        )
        configureTabBar()
    }

    static func applyNavigationBarTypography(
        to navigationBar: UINavigationBar,
        foregroundColor: UIColor,
        tintColor: UIColor?,
        withSeparator: Bool
    ) {
        navigationBar.standardAppearance = navigationBarAppearance(
            copying: navigationBar.standardAppearance,
            foregroundColor: foregroundColor,
            withSeparator: withSeparator
        )

        if let compactAppearance = navigationBar.compactAppearance {
            navigationBar.compactAppearance = navigationBarAppearance(
                copying: compactAppearance,
                foregroundColor: foregroundColor,
                withSeparator: withSeparator
            )
        }

        if let scrollEdgeAppearance = navigationBar.scrollEdgeAppearance {
            navigationBar.scrollEdgeAppearance = navigationBarAppearance(
                copying: scrollEdgeAppearance,
                foregroundColor: foregroundColor,
                withSeparator: withSeparator
            )
        }

        if let compactScrollEdgeAppearance = navigationBar.compactScrollEdgeAppearance {
            navigationBar.compactScrollEdgeAppearance = navigationBarAppearance(
                copying: compactScrollEdgeAppearance,
                foregroundColor: foregroundColor,
                withSeparator: withSeparator
            )
        }

        if let navigationItem = navigationBar.topItem {
            applyNavigationItemTypography(
                to: navigationItem,
                foregroundColor: foregroundColor,
                withSeparator: withSeparator
            )
        }

        var titleTextAttributes = navigationBar.titleTextAttributes ?? [:]
        titleTextAttributes[.font] = FreakFontResolver.navigationInlineTitleFont()
        titleTextAttributes[.foregroundColor] = foregroundColor
        navigationBar.titleTextAttributes = titleTextAttributes

        var largeTitleTextAttributes = navigationBar.largeTitleTextAttributes ?? [:]
        largeTitleTextAttributes[.font] = FreakFontResolver.navigationLargeTitleFont()
        largeTitleTextAttributes[.foregroundColor] = foregroundColor
        navigationBar.largeTitleTextAttributes = largeTitleTextAttributes

        if let tintColor {
            navigationBar.tintColor = tintColor
        }

        navigationBar.setNeedsLayout()
    }

    private static func configureNavigationBar(
        foregroundColor: UIColor,
        tintColor: UIColor?
    ) {
        let appearance = UINavigationBarAppearance()
        appearance.configureWithDefaultBackground()
        applyNavigationTypography(
            to: appearance,
            foregroundColor: foregroundColor
        )

        let navigationBar = UINavigationBar.appearance()
        navigationBar.standardAppearance = appearance
        navigationBar.compactAppearance = appearance
        navigationBar.scrollEdgeAppearance = appearance
        navigationBar.compactScrollEdgeAppearance = appearance
        navigationBar.titleTextAttributes = appearance.titleTextAttributes
        navigationBar.largeTitleTextAttributes = appearance.largeTitleTextAttributes
        navigationBar.tintColor = tintColor
    }

    private static func applyNavigationItemTypography(
        to navigationItem: UINavigationItem,
        foregroundColor: UIColor,
        withSeparator: Bool
    ) {
        if let standardAppearance = navigationItem.standardAppearance {
            navigationItem.standardAppearance = navigationBarAppearance(
                copying: standardAppearance,
                foregroundColor: foregroundColor,
                withSeparator: withSeparator
            )
        }

        if let compactAppearance = navigationItem.compactAppearance {
            navigationItem.compactAppearance = navigationBarAppearance(
                copying: compactAppearance,
                foregroundColor: foregroundColor,
                withSeparator: withSeparator
            )
        }

        if let scrollEdgeAppearance = navigationItem.scrollEdgeAppearance {
            navigationItem.scrollEdgeAppearance = navigationBarAppearance(
                copying: scrollEdgeAppearance,
                foregroundColor: foregroundColor,
                withSeparator: withSeparator
            )
        }

        if let compactScrollEdgeAppearance = navigationItem.compactScrollEdgeAppearance {
            navigationItem.compactScrollEdgeAppearance = navigationBarAppearance(
                copying: compactScrollEdgeAppearance,
                foregroundColor: foregroundColor,
                withSeparator: withSeparator
            )
        }
    }

    private static func navigationBarAppearance(
        copying appearance: UINavigationBarAppearance,
        foregroundColor: UIColor,
        withSeparator: Bool
    ) -> UINavigationBarAppearance {
        let appearance = appearance.copy()
        applyNavigationTypography(
            to: appearance,
            foregroundColor: foregroundColor
        )
        appearance.shadowColor = withSeparator ? .separator : .clear
        return appearance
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
