//
//  AsFrame+EXT.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 28.04.2025.
//

import SwiftUI

/// ``FContainer`` with paddings and stroke, but without the shadow
/// 
///  > Important:
/// This object is expected to be updated and restructured in the future, use with caution.
public struct AsFrame: ViewModifier {
    private let topPadding: CGFloat
    private let leftPadding: CGFloat
    private let rightPadding: CGFloat
    private let bottomPadding: CGFloat
    private let cornerRadius: CGFloat
    private let strokeColor: Color
    private let lineWidth: CGFloat
    
    public init(
        topPadding: CGFloat,
        leftPadding: CGFloat,
        rightPadding: CGFloat,
        bottomPadding: CGFloat,
        cornerRadius: CGFloat,
        strokeColor: Color,
        lineWidth: CGFloat
    ) {
        self.topPadding = topPadding
        self.leftPadding = leftPadding
        self.rightPadding = rightPadding
        self.bottomPadding = bottomPadding
        self.cornerRadius = cornerRadius
        self.strokeColor = strokeColor
        self.lineWidth = lineWidth
    }

    public func body(content: Content) -> some View {
        content
            .paddings(
                left: leftPadding,
                right: rightPadding,
                top: topPadding,
                bottom: bottomPadding
            )
            .cornerRadius(cornerRadius)
            .overlay(
                RoundedRectangle(cornerRadius: cornerRadius)
                    .stroke(strokeColor, lineWidth: lineWidth)
            )
    }
}

extension View {
    public func asFrame(
        topPadding: CGFloat,
        leftPadding: CGFloat,
        rightPadding: CGFloat,
        bottomPadding: CGFloat,
        cornerRadius: CGFloat,
        strokeColor: Color,
        lineWidth: CGFloat
    ) -> some View {
        modifier(AsFrame(
            topPadding: topPadding,
            leftPadding: leftPadding,
            rightPadding: rightPadding,
            bottomPadding: bottomPadding,
            cornerRadius: cornerRadius,
            strokeColor: strokeColor,
            lineWidth: lineWidth
        ))
    }
}
