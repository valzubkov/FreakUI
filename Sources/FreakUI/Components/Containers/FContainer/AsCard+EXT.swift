//
//  AsCard+EXT.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 28.04.2025.
//

import SwiftUI

/// ``FContainer`` with paddings and shadow, but without the stroke
/// 
///  > Important:
/// This object is expected to be updated and restructured in the future, use with caution.
public struct AsCard: ViewModifier {
    private let topPadding: CGFloat
    private let leftPadding: CGFloat
    private let rightPadding: CGFloat
    private let bottomPadding: CGFloat
    private let cornerRadius: CGFloat
    private let backgroundColor: Color
    private let shadowOpacity: Double
    
    public init(
        topPadding: CGFloat,
        leftPadding: CGFloat,
        rightPadding: CGFloat,
        bottomPadding: CGFloat,
        cornerRadius: CGFloat,
        backgroundColor: Color,
        shadowOpacity: Double
    ) {
        self.topPadding = topPadding
        self.leftPadding = leftPadding
        self.rightPadding = rightPadding
        self.bottomPadding = bottomPadding
        self.cornerRadius = cornerRadius
        self.backgroundColor = backgroundColor
        self.shadowOpacity = shadowOpacity
    }

    public func body(content: Content) -> some View {
        content
            .paddings(
                left: leftPadding,
                right: rightPadding,
                top: topPadding,
                bottom: bottomPadding
            )
            .background(backgroundColor)
            .cornerRadius(cornerRadius)
            .shadow(color: Color(.black.opacity(shadowOpacity)), radius: cornerRadius, x: 0, y: 0)
    }
}

extension View {
    public func asCard(
        topPadding: CGFloat,
        leftPadding: CGFloat,
        rightPadding: CGFloat,
        bottomPadding: CGFloat,
        cornerRadius: CGFloat,
        backgroundColor: Color,
        shadowOpacity: Double
    ) -> some View {
        modifier(AsCard(
            topPadding: topPadding,
            leftPadding: leftPadding,
            rightPadding: rightPadding,
            bottomPadding: bottomPadding,
            cornerRadius: cornerRadius,
            backgroundColor: backgroundColor,
            shadowOpacity: shadowOpacity
        ))
    }
}
