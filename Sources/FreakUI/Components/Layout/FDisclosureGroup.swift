//
//  FDisclosureGroup.swift
//  FreakUI
//

import SwiftUI

/// Selects the disclosure's initial collapsed or expanded state.
public enum FDisclosureInitialState: CaseIterable, Sendable, Equatable {
    case collapsed
    case expanded
}

/// Places the disclosure chevron before or after its label.
public enum FDisclosureChevronPlacement: CaseIterable, Sendable, Equatable {
    case left
    case right
}

/// A custom disclosure surface with predictable paddings and chevron placement.
public struct FDisclosureGroup<Details: View>: View {
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    private let label: String
    private let icon: String?
    private let chevronPlacement: FDisclosureChevronPlacement
    private let size: FComponentSize
    private let horizontalSizingMode: FHorizontalSizingMode
    private let appearance: FSurfaceAppearance
    private let haptic: FHapticImpact?
    private let details: Details

    @State private var isExpanded: Bool

    /// Creates a self-managed disclosure whose initial state is set once at creation.
    public init(
        label: String,
        icon: String? = nil,
        initialState: FDisclosureInitialState = .collapsed,
        chevronPlacement: FDisclosureChevronPlacement = .right,
        size: FComponentSize = .medium,
        horizontalSizingMode: FHorizontalSizingMode = .fillContainer,
        appearance: FSurfaceAppearance = .filled,
        haptic: FHapticImpact? = nil,
        @ViewBuilder details: () -> Details
    ) {
        self.label = label
        self.icon = icon
        self.chevronPlacement = chevronPlacement
        self.size = size
        self.horizontalSizingMode = horizontalSizingMode
        self.appearance = appearance
        self.haptic = haptic
        self.details = details()
        self._isExpanded = State(initialValue: initialState == .expanded)
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: isExpanded ? size.verticalPadding : 0) {
            Button {
                if let haptic { FHapticManager.shared.play(haptic) }
                withAnimation(reduceMotion ? nil : .easeInOut(duration: 0.2)) {
                    isExpanded.toggle()
                }
            } label: {
                HStack(spacing: size.compactGap) {
                    if chevronPlacement == .left { chevron }
                    if let icon { Image(systemName: icon).font(size.iconFont) }
                    Text(label).font(size.emphasizedBodyFont)
                    if usesAvailableWidth { Spacer(minLength: 0) }
                    if chevronPlacement == .right { chevron }
                }
                .contentShape(Rectangle())
                .fMinimumHitTarget()
            }
            .buttonStyle(.plain)
            .accessibilityValue(isExpanded ? "Expanded" : "Collapsed")

            if isExpanded { details.transition(.opacity) }
        }
        .padding(.horizontal, size.horizontalPadding)
        .padding(.vertical, size.verticalPadding)
        .fHorizontalSizing(horizontalSizingMode, alignment: .leading)
        .fSurface(appearance, cornerRadius: size.cornerRadius)
    }

    private var chevron: some View {
        Image(systemName: "chevron.right")
            .font(size.iconFont)
            .rotationEffect(.degrees(isExpanded ? 90 : 0))
            .animation(reduceMotion ? nil : .easeInOut(duration: 0.2), value: isExpanded)
            .accessibilityHidden(true)
    }

    private var usesAvailableWidth: Bool {
        horizontalSizingMode != .hugContents
    }
}
