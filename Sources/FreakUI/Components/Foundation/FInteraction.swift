//
//  FInteraction.swift
//  FreakUI
//

import SwiftUI

/// Describes optional action or navigation behavior owned by a FreakUI component.
///
/// Use `.action` for behavior without a chevron and `.navigation` when the
/// component opens another destination and should display that affordance.
///
/// ```swift
/// FDataRow(
///     label: .string("Details"),
///     value: .int(4),
///     interaction: .navigation(haptic: .light) { showDetails() }
/// )
/// ```
public enum FInteraction {
    case none
    case action(
        haptic: FHapticImpact? = nil,
        action: @MainActor () -> Void
    )
    case navigation(
        haptic: FHapticImpact? = nil,
        action: @MainActor () -> Void
    )
}

extension FInteraction {
    var showsNavigationAffordance: Bool {
        if case .navigation = self { true } else { false }
    }

    @MainActor
    func perform() {
        switch self {
        case .none:
            return
        case let .action(haptic, action), let .navigation(haptic, action):
            if let haptic {
                FHapticManager.shared.play(haptic)
            }
            action()
        }
    }
}
