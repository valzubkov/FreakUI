//
//  FContainer.swift
//  FreakUI
//

import SwiftUI

/// Applies a FreakUI surface and component-specific spacing to arbitrary content.
///
/// ```swift
/// FContainer(
///     appearance: .filled.withOutline(.init(color: .primaryAccent)),
///     size: .medium,
///     horizontalSizingMode: .fillContainer,
///     alignment: .left
/// ) {
///     Text("Content")
/// }
/// ```
public struct FContainer<Content: View>: View {
    private let appearance: FSurfaceAppearance
    private let size: FComponentSize
    private let horizontalSizingMode: FHorizontalSizingMode
    private let verticalSizingMode: FVerticalSizingMode
    private let alignment: FContentAlignment
    private let content: Content

    /// Creates a tokenized content surface.
    ///
    /// - Parameters:
    ///   - appearance: Independent fill, outline, and elevation treatment.
    ///   - size: Controls component-specific padding and radius.
    ///   - horizontalSizingMode: Defaults to filling the parent.
    ///   - verticalSizingMode: Defaults to hugging content.
    ///   - alignment: Internal content alignment when additional width exists.
    ///   - content: Unrestricted client content.
    public init(
        appearance: FSurfaceAppearance = .filled,
        size: FComponentSize = .medium,
        horizontalSizingMode: FHorizontalSizingMode = .fillContainer,
        verticalSizingMode: FVerticalSizingMode = .hugContents,
        alignment: FContentAlignment = .left,
        @ViewBuilder content: () -> Content
    ) {
        self.appearance = appearance
        self.size = size
        self.horizontalSizingMode = horizontalSizingMode
        self.verticalSizingMode = verticalSizingMode
        self.alignment = alignment
        self.content = content()
    }

    public var body: some View {
        content
            .padding(.horizontal, size.horizontalPadding)
            .padding(.vertical, size.verticalPadding)
            .fSizing(
                horizontal: horizontalSizingMode,
                vertical: verticalSizingMode,
                alignment: alignment.alignment
            )
            .fSurface(appearance, cornerRadius: size.cornerRadius)
    }
}
