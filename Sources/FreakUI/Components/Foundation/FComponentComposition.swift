//
//  FComponentComposition.swift
//  FreakUI
//

import SwiftUI

struct FInteractiveContent<Content: View>: View {
    let interaction: FInteraction
    let content: Content

    init(interaction: FInteraction, @ViewBuilder content: () -> Content) {
        self.interaction = interaction
        self.content = content()
    }

    @ViewBuilder
    var body: some View {
        switch interaction {
        case .none:
            content
        case .action, .navigation:
            Button { interaction.perform() } label: {
                content.fMinimumHitTarget()
            }
                .buttonStyle(.plain)
        }
    }
}

struct FOptionalSurface: ViewModifier {
    let appearance: FSurfaceAppearance?
    let size: FComponentSize
    let addsPadding: Bool
    let horizontalSizingMode: FHorizontalSizingMode
    let verticalSizingMode: FVerticalSizingMode
    let alignment: Alignment

    @ViewBuilder
    func body(content: Content) -> some View {
        if let appearance {
            content
                .padding(.horizontal, addsPadding ? size.horizontalPadding : 0)
                .padding(.vertical, addsPadding ? size.verticalPadding : 0)
                .fSizing(
                    horizontal: horizontalSizingMode,
                    vertical: verticalSizingMode,
                    alignment: alignment
                )
                .fSurface(appearance, cornerRadius: size.cornerRadius)
        } else {
            content.fSizing(
                horizontal: horizontalSizingMode,
                vertical: verticalSizingMode,
                alignment: alignment
            )
        }
    }
}

extension View {
    func fOptionalSurface(
        _ appearance: FSurfaceAppearance?,
        size: FComponentSize,
        addsPadding: Bool = true,
        horizontalSizingMode: FHorizontalSizingMode,
        verticalSizingMode: FVerticalSizingMode,
        alignment: Alignment = .center
    ) -> some View {
        modifier(
            FOptionalSurface(
                appearance: appearance,
                size: size,
                addsPadding: addsPadding,
                horizontalSizingMode: horizontalSizingMode,
                verticalSizingMode: verticalSizingMode,
                alignment: alignment
            )
        )
    }
}

struct FNavigationChevron: View {
    let size: FComponentSize

    var body: some View {
        Image(systemName: "chevron.right")
            .font(size.iconFont)
            .foregroundStyle(.secondaryFont)
            .accessibilityHidden(true)
    }
}
