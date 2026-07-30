//
//  ViewUtilities.swift
//  FreakUI
//

import SwiftUI

private struct FSingleLineLimit: ViewModifier {
    func body(content: Content) -> some View {
        content.lineLimit(1).truncationMode(.tail)
    }
}

private struct FOnFirstAppear: ViewModifier {
    @State private var didAppear = false
    let action: @MainActor () -> Void

    func body(content: Content) -> some View {
        content.onAppear {
            guard !didAppear else { return }
            didAppear = true
            action()
        }
    }
}

private struct FPaddings: ViewModifier {
    let left: CGFloat
    let right: CGFloat
    let top: CGFloat
    let bottom: CGFloat

    func body(content: Content) -> some View {
        content
            .padding(.leading, left)
            .padding(.trailing, right)
            .padding(.top, top)
            .padding(.bottom, bottom)
    }
}

public extension View {
    /// Limits this view to one line and truncates overflowing content at the tail.
    func singleLineLimit() -> some View {
        modifier(FSingleLineLimit())
    }

    /// Runs a synchronous action once during this view identity's lifetime.
    func onFirstAppear(perform action: @escaping @MainActor () -> Void) -> some View {
        modifier(FOnFirstAppear(action: action))
    }

    /// Applies independent FreakUI-compatible edge paddings.
    func paddings(
        left: CGFloat,
        right: CGFloat,
        top: CGFloat,
        bottom: CGFloat
    ) -> some View {
        modifier(FPaddings(left: left, right: right, top: top, bottom: bottom))
    }
}
