//
//  AccessibilityInfrastructure.swift
//  FreakUI
//

import SwiftUI

extension View {
    /// Gives a custom interactive component Apple's standard minimum hit area.
    func fMinimumHitTarget() -> some View {
        frame(minWidth: 44, minHeight: 44)
            .contentShape(Rectangle())
    }
}
