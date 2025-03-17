//
//  Containers.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 21.12.2024.
//

import SwiftUI

// MARK: - Universal

public enum ContainerStyle {
    case card
    case frame
    case block
}

public struct Container: ViewModifier {
    private let style: ContainerStyle
    
    private let topPadding: CGFloat
    private let rightPadding: CGFloat
    private let bottomPadding: CGFloat
    private let leftPadding: CGFloat
    
    public init(
        style: ContainerStyle,
        topPadding: CGFloat,
        rightPadding: CGFloat,
        bottomPadding: CGFloat,
        leftPadding: CGFloat
    ) {
        self.style = style
        self.topPadding = topPadding
        self.rightPadding = rightPadding
        self.bottomPadding = bottomPadding
        self.leftPadding = leftPadding
    }

    public func body(content: Content) -> some View {
        switch style {
        case .card:
            content
                .asCard(
                    topPadding: topPadding,
                    leftPadding: leftPadding,
                    rightPadding: rightPadding,
                    bottomPadding: bottomPadding,
                    cornerRadius: 16,
                    backgroundColor: .secondaryBackground,
                    shadowOpacity: 0.03
                )
        case .frame:
            content
                .asFrame(
                    topPadding: topPadding,
                    leftPadding: leftPadding,
                    rightPadding: rightPadding,
                    bottomPadding: bottomPadding,
                    cornerRadius: 8,
                    strokeColor: .primaryAccent
                )
        case .block:
            content
                .asBlock(
                    topPadding: topPadding,
                    leftPadding: leftPadding,
                    rightPadding: rightPadding,
                    bottomPadding: bottomPadding,
                    cornerRadius: 0,
                    backgroundColor: .secondaryBackground,
                    strokeColor: .primaryAccent.opacity(0.1),
                    lineWidth: 1,
                    strokeSides: [.all]
                )
        }
    }
}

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
            .padding(.top, topPadding)
            .padding(.leading, leftPadding)
            .padding(.trailing, rightPadding)
            .padding(.bottom, bottomPadding)
            .background(backgroundColor)
            .cornerRadius(cornerRadius)
            .shadow(color: Color(.black.opacity(shadowOpacity)), radius: cornerRadius, x: 0, y: 0)
    }
}

public struct AsFrame: ViewModifier {
    private let topPadding: CGFloat
    private let leftPadding: CGFloat
    private let rightPadding: CGFloat
    private let bottomPadding: CGFloat
    private let cornerRadius: CGFloat
    private let strokeColor: Color
    
    public init(
        topPadding: CGFloat,
        leftPadding: CGFloat,
        rightPadding: CGFloat,
        bottomPadding: CGFloat,
        cornerRadius: CGFloat,
        strokeColor: Color
    ) {
        self.topPadding = topPadding
        self.leftPadding = leftPadding
        self.rightPadding = rightPadding
        self.bottomPadding = bottomPadding
        self.cornerRadius = cornerRadius
        self.strokeColor = strokeColor
    }

    public func body(content: Content) -> some View {
        content
            .padding(.top, topPadding)
            .padding(.leading, leftPadding)
            .padding(.trailing, rightPadding)
            .padding(.bottom, bottomPadding)
            .cornerRadius(cornerRadius)
            .overlay(
                RoundedRectangle(cornerRadius: cornerRadius)
                    .stroke(style: StrokeStyle(lineWidth: 0.3))
                    .foregroundStyle(strokeColor)
            )
    }
}

public struct AsBlock: ViewModifier {
    private let topPadding: CGFloat
    private let leftPadding: CGFloat
    private let rightPadding: CGFloat
    private let bottomPadding: CGFloat
    private let cornerRadius: CGFloat
    private let backgroundColor: Color
    private let strokeColor: Color
    private let lineWidth: CGFloat
    private let strokeSides: [StrokeSide]
    
    public init(
        topPadding: CGFloat,
        leftPadding: CGFloat,
        rightPadding: CGFloat,
        bottomPadding: CGFloat,
        cornerRadius: CGFloat,
        backgroundColor: Color,
        strokeColor: Color,
        lineWidth: CGFloat,
        strokeSides: [StrokeSide]
    ) {
        self.topPadding = topPadding
        self.leftPadding = leftPadding
        self.rightPadding = rightPadding
        self.bottomPadding = bottomPadding
        self.cornerRadius = cornerRadius
        self.backgroundColor = backgroundColor
        self.strokeColor = strokeColor
        self.lineWidth = lineWidth
        self.strokeSides = strokeSides
    }

    public func body(content: Content) -> some View {
        content
            .padding(.top, topPadding)
            .padding(.leading, leftPadding)
            .padding(.trailing, rightPadding)
            .padding(.bottom, bottomPadding)
            .background(
                RoundedRectangle(cornerRadius: cornerRadius)
                    .fill(backgroundColor)
            )
            .overlay(
                SideStrokeShape(cornerRadius: cornerRadius, strokeSides: strokeSides, lineWidth: lineWidth)
                    .stroke(strokeColor, lineWidth: lineWidth)
            )
    }
}

extension View {
    public func asCard(
        topPadding: CGFloat = 16,
        leftPadding: CGFloat = 16,
        rightPadding: CGFloat = 16,
        bottomPadding: CGFloat = 16,
        cornerRadius: CGFloat = 16,
        backgroundColor: Color,
        shadowOpacity: Double = 0.1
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
    
    public func asFrame(
        topPadding: CGFloat = 16,
        leftPadding: CGFloat = 16,
        rightPadding: CGFloat = 16,
        bottomPadding: CGFloat = 16,
        cornerRadius: CGFloat = 16,
        strokeColor: Color = .primaryFont
    ) -> some View {
        modifier(AsFrame(
            topPadding: topPadding,
            leftPadding: leftPadding,
            rightPadding: rightPadding,
            bottomPadding: bottomPadding,
            cornerRadius: cornerRadius,
            strokeColor: strokeColor
        ))
    }
    
    public func asBlock(
        topPadding: CGFloat = 16,
        leftPadding: CGFloat = 16,
        rightPadding: CGFloat = 16,
        bottomPadding: CGFloat = 16,
        cornerRadius: CGFloat = 16,
        backgroundColor: Color = .primaryAccent,
        strokeColor: Color = .primaryAccent.opacity(0.1),
        lineWidth: CGFloat = 1,
        strokeSides: [StrokeSide]
    ) -> some View {
        modifier(AsBlock(
            topPadding: topPadding,
            leftPadding: leftPadding,
            rightPadding: rightPadding,
            bottomPadding: bottomPadding,
            cornerRadius: cornerRadius,
            backgroundColor: backgroundColor,
            strokeColor: strokeColor,
            lineWidth: lineWidth,
            strokeSides: strokeSides
        ))
    }
    
    public func container(
        style: ContainerStyle,
        topPadding: CGFloat,
        leftPadding: CGFloat,
        rightPadding: CGFloat,
        bottomPadding: CGFloat
    ) -> some View {
        self.modifier(Container(
            style: style,
            topPadding: topPadding,
            rightPadding: leftPadding,
            bottomPadding: rightPadding,
            leftPadding: bottomPadding
        ))
    }
}


// MARK: - Specific

public struct InfoBlock: ViewModifier {
    public init() {}
    
    public func body(content: Content) -> some View {
        content
            .asBlock(
                topPadding: 16,
                leftPadding: 12,
                rightPadding: 12,
                bottomPadding: 12,
                cornerRadius: 4,
                backgroundColor: .secondaryBackground,
                strokeColor: .clear,
                lineWidth: 0,
                strokeSides: [.all]
            )
    }
}

public struct TextEditorBlock: ViewModifier {
    public init() {}
    
    public func body(content: Content) -> some View {
        content
            .font(.bodyMD)
            .multilineTextAlignment(.leading)
            .textEditorStyle(.plain)
            .asBlock(
                topPadding: 4,
                leftPadding: 12,
                rightPadding: 8,
                bottomPadding: 2,
                cornerRadius: 0,
                backgroundColor: .secondaryBackground,
                strokeColor: .clear,
                lineWidth: 0,
                strokeSides: [.all]
            )
    }
}

extension View {
    public func infoBlock() -> some View {
        self.modifier(InfoBlock())
    }
    
    public func textEditor() -> some View {
        modifier(TextEditorBlock())
    }
}
