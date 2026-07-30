//
//  FTag.swift
//  FreakUI
//

import SwiftUI

/// Selects solid or outlined-filled tag treatment.
public enum FTagStyle: CaseIterable, Sendable, Equatable {
    case solid
    case outlinedFilled
}

/// A compact textual tag with an optional accessible removal control.
public struct FTag: View {
    private let label: String
    private let style: FTagStyle
    private let size: FComponentSize
    private let horizontalSizingMode: FHorizontalSizingMode
    private let color: Color
    private let labelColor: Color?
    private let removalHaptic: FHapticImpact?
    private let onRemove: (@MainActor () -> Void)?

    /// Creates a non-interactive tag without a removal control.
    public init(
        _ label: String,
        style: FTagStyle = .solid,
        size: FComponentSize = .medium,
        horizontalSizingMode: FHorizontalSizingMode = .hugContents,
        color: Color = .primaryAccent,
        labelColor: Color? = nil
    ) {
        self.label = label
        self.style = style
        self.size = size
        self.horizontalSizingMode = horizontalSizingMode
        self.color = color
        self.labelColor = labelColor
        self.removalHaptic = nil
        self.onRemove = nil
    }

    /// Creates a tag with a separately accessible removal control.
    public init(
        _ label: String,
        style: FTagStyle = .solid,
        size: FComponentSize = .medium,
        horizontalSizingMode: FHorizontalSizingMode = .hugContents,
        color: Color = .primaryAccent,
        labelColor: Color? = nil,
        removalHaptic: FHapticImpact? = nil,
        onRemove: @escaping @MainActor () -> Void
    ) {
        self.label = label
        self.style = style
        self.size = size
        self.horizontalSizingMode = horizontalSizingMode
        self.color = color
        self.labelColor = labelColor
        self.removalHaptic = removalHaptic
        self.onRemove = onRemove
    }

    public var body: some View {
        HStack(spacing: size.compactGap) {
            Text(label)
                .font(size.titleFont)
                .lineLimit(1)

            if let onRemove {
                Button {
                    if let removalHaptic { FHapticManager.shared.play(removalHaptic) }
                    onRemove()
                } label: {
                    Image(systemName: "xmark")
                        .font(size.iconFont)
                        .frame(minWidth: 24, minHeight: 24)
                        .fMinimumHitTarget()
                }
                .buttonStyle(.plain)
                .accessibilityLabel("Remove \(label)")
            }
        }
        .padding(.horizontal, size.horizontalPadding)
        .padding(.vertical, size.verticalPadding / 2)
        .fHorizontalSizing(horizontalSizingMode, alignment: .leading)
        .foregroundStyle(labelColor ?? defaultLabelColor)
        .background(style == .solid ? color : color.opacity(0.1))
        .clipShape(RoundedRectangle(cornerRadius: size.cornerRadius))
        .overlay {
            RoundedRectangle(cornerRadius: size.cornerRadius)
                .stroke(style == .outlinedFilled ? color : .clear, lineWidth: style == .outlinedFilled ? 0.8 : 0)
        }
    }

    private var defaultLabelColor: Color {
        style == .solid ? .primaryInvertedFont : color
    }

}
