//
//  FContainer+EXT.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 28.04.2025.
//

import SwiftUI

public enum FContainerStyle {
    case card
    case block
    case frame
}

extension FContainerStyle: CaseIterable {
    public static var allCases: [FContainerStyle] = [
        .card,
        .block,
        .frame
    ]
    
    public var displayName: String {
        switch self {
        case .card:
            return "Card"
        case .block:
            return "Block"
        case .frame:
            return "Frame"
        }
    }
}

public enum FContainerSize {
    case small
    case medium
    case large
}

extension FContainerSize: CaseIterable {
    public static var allCases: [FContainerSize] = [
        .large,
        .medium,
        .small
    ]
    
    public var displayName: String {
        switch self {
        case .large:
            return "Large"
        case .medium:
            return "Medium"
        case .small:
            return "Small"
        }
    }
}

public enum FContainerSizingMode {
    case hugContents
    case fillContainer
}

extension FContainerSizingMode: CaseIterable {
    public static var allCases: [FContainerSizingMode] = [
        .hugContents,
        .fillContainer
    ]
    
    public var displayName: String {
        switch self {
        case .hugContents:
            return "Hug"
        case .fillContainer:
            return "Fill"
        }
    }
}

public enum FContainerAlignment {
    case left
    case center
    case right
}

extension FContainerAlignment: CaseIterable {
    public static var allCases: [FContainerAlignment] = [
        .left,
        .center,
        .right
    ]
    
    public var displayName: String {
        switch self {
        case .left:
            return "Left"
        case .center:
            return "Center"
        case .right:
            return "Right"
        }
    }
}

public struct FContainerModifier: ViewModifier {
    private let style: FContainerStyle
    
    private let backgroundColor: Color
    
    private let topPadding: CGFloat
    private let rightPadding: CGFloat
    private let bottomPadding: CGFloat
    private let leftPadding: CGFloat
    
    private let cornerRadius: CGFloat
    private let strokeColor: Color
    private let shadowOpacity: Double
    private let lineWidth: CGFloat
    
    public init(
        style: FContainerStyle,
        backgroundColor: Color,
        topPadding: CGFloat,
        rightPadding: CGFloat,
        bottomPadding: CGFloat,
        leftPadding: CGFloat,
        cornerRadius: CGFloat,
        shadowOpacity: Double,
        strokeColor: Color,
        lineWidth: CGFloat
    ) {
        self.style = style
        self.backgroundColor = backgroundColor
        self.topPadding = topPadding
        self.rightPadding = rightPadding
        self.bottomPadding = bottomPadding
        self.leftPadding = leftPadding
        self.cornerRadius = cornerRadius
        self.shadowOpacity = shadowOpacity
        self.strokeColor = strokeColor
        self.lineWidth = lineWidth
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
                    cornerRadius: cornerRadius,
                    backgroundColor: backgroundColor,
                    shadowOpacity: shadowOpacity
                )
        case .block:
            content
                .asBlock(
                    topPadding: topPadding,
                    leftPadding: leftPadding,
                    rightPadding: rightPadding,
                    bottomPadding: bottomPadding,
                    cornerRadius: cornerRadius,
                    backgroundColor: backgroundColor,
                    strokeColor: strokeColor,
                    lineWidth: lineWidth
                )
        case .frame:
            content
                .asFrame(
                    topPadding: topPadding,
                    leftPadding: leftPadding,
                    rightPadding: rightPadding,
                    bottomPadding: bottomPadding,
                    cornerRadius: cornerRadius,
                    strokeColor: strokeColor,
                    lineWidth: lineWidth
                )
        }
    }
}

extension View {
    /// ViewExtension for convenient usage
    ///
    /// - Parameters:
    ///   - style: ``FContainterStyle``
    ///   - backgroundColor: ``Color``
    ///   - topPadding: ``CGFloat``
    ///   - leftPadding: ``CGFloat``
    ///   - rightPadding: ``CGFloat``
    ///   - bottomPadding: ``CGFloat``
    ///   - cornerRadius: ``CGFloat``
    ///   - shadowOpacity: ``Double``
    ///   - strokeColor: ``Color``
    ///   - lineWidth: ``CGFloat``
    public func fContainerModifier(
        style: FContainerStyle,
        backgroundColor: Color,
        topPadding: CGFloat,
        leftPadding: CGFloat,
        rightPadding: CGFloat,
        bottomPadding: CGFloat,
        cornerRadius: CGFloat,
        shadowOpacity: Double,
        strokeColor: Color,
        lineWidth: CGFloat
    ) -> some View {
        self.modifier(FContainerModifier(
            style: style,
            backgroundColor: backgroundColor,
            topPadding: topPadding,
            rightPadding: rightPadding,
            bottomPadding: bottomPadding,
            leftPadding: leftPadding,
            cornerRadius: cornerRadius,
            shadowOpacity: shadowOpacity,
            strokeColor: strokeColor,
            lineWidth: lineWidth
        ))
    }
}

/// Container with 3 styles and 18 appearances
///
/// ``FContainerStyle``:
/// - card, block, frame
///
/// ``FContainerSize``:
/// - large, medium, small
///
/// ``FContainerSizingMode``:
/// - hugContents, fillContainer
///
/// ``FContainerAlignment``:
/// - left, center, right
///
/// ```swift
/// FContainer(
///    style: .card,
///    size: .medium,
///    sizingMode: .fillContainer,
///    alignment: .left,
///    backgroundColor: .secondaryBackground,
///    strokeColor: .secondaryFont
/// ) {
///    content
/// }
///```
public struct FContainer<Content: View>: View {
    private let style: FContainerStyle
    private let size: FContainerSize
    private let sizingMode: FContainerSizingMode
    private let alignment: FContainerAlignment
    private let backgroundColor: Color
    private let strokeColor: Color?
    private let content: Content
    
    public init(
        style: FContainerStyle,
        size: FContainerSize,
        sizingMode: FContainerSizingMode,
        alignment: FContainerAlignment,
        backgroundColor: Color,
        strokeColor: Color? = nil,
        ViewBuilder content: () -> Content
    ) {
        self.style = style
        self.size = size
        self.sizingMode = sizingMode
        self.alignment = alignment
        self.backgroundColor = backgroundColor
        self.strokeColor = strokeColor
        self.content = content()
    }
    
    /// Defines the horizontal padding based on ``FContainerSize``
    /// - Returns: ``CGFloat``
    private func getHorizontalPadding() -> CGFloat {
        switch size {
        case .small:
            return .paddingS
        case .medium:
            return .paddingM
        case .large:
            return .paddingL
        }
    }
    
    /// Defines the vertical padding based on ``FContainerSize``
    /// - Returns: ``CGFloat``
    private func getVerticalPadding() -> CGFloat {
        switch size {
        case .small:
            return .paddingS
        case .medium:
            return .paddingM
        case .large:
            return .paddingL
        }
    }
    
    /// Defines the corner radius based on ``FContainerSize``
    /// - Returns: ``CGFloat``
    private func getCornerRadius() -> CGFloat {
        switch size {
        case .small:
            return .radius2XS
        case .medium:
            return .radiusXS
        case .large:
            return .radiusS
        }
    }
    
    /// Returns ``strokeColor`` if specified, returns ``.clear`` if not specified
    /// - Returns: ``Color``
    private func getStrokeColor() -> Color {
        if let strokeColor = strokeColor {
            return strokeColor
        } else {
            return .clear
        }
    }
    
    public var body: some View {
        HStack {
            if sizingMode == .fillContainer, alignment == .right || alignment == .center {
                Spacer()
            }
            content
            if sizingMode == .fillContainer, alignment == .left || alignment == .center {
                Spacer()
            }
        }
        .fContainerModifier(
            style: style,
            backgroundColor: backgroundColor,
            topPadding: getVerticalPadding(),
            leftPadding: getHorizontalPadding(),
            rightPadding: getHorizontalPadding(),
            bottomPadding: getVerticalPadding(),
            cornerRadius: getCornerRadius(),
            shadowOpacity: 0.1,
            strokeColor: getStrokeColor(),
            lineWidth: 0.5
        )
    }
}

struct Container_Previews: PreviewProvider {
    static var previews: some View {
        FPreviewWrapper(title: "Container") {
            FContainer(
                style: .card,
                size: .medium,
                sizingMode: .fillContainer,
                alignment: .left,
                backgroundColor: .secondaryBackground
            ) {
                Text(
                    "Container"
                )
            }
            FContainer(
                style: .block,
                size: .medium,
                sizingMode: .fillContainer,
                alignment: .center,
                backgroundColor: .secondaryBackground,
                strokeColor: .secondaryFont
            ) {
                Text(
                    "Container"
                )
            }
            FContainer(
                style: .frame,
                size: .medium,
                sizingMode: .fillContainer,
                alignment: .right,
                backgroundColor: .secondaryBackground,
                strokeColor: .secondaryFont
            ) {
                Text(
                    "Container"
                )
            }
            Spacer()
        }
    }
}
