//
//  FBottomOverlay.swift
//  FreakUI
//

import SwiftUI

/// Places arbitrary content at the safe bottom boundary using FreakUI page spacing.
public struct FBottomOverlay<Content: View>: View {
    private let alignment: FContentAlignment
    private let content: Content

    /// Creates a full-boundary bottom overlay with left, center, or right content alignment.
    public init(
        alignment: FContentAlignment = .center,
        @ViewBuilder content: () -> Content
    ) {
        self.alignment = alignment
        self.content = content()
    }

    public var body: some View {
        HStack {
            if alignment != .left { Spacer(minLength: 0) }
            content
            if alignment != .right { Spacer(minLength: 0) }
        }
        .padding(.horizontal, .paddingStandard)
        .padding(.bottom, .paddingStandard)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottom)
    }
}
