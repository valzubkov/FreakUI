//
//  FTag.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 10.03.2025.
//

import SwiftUI

public enum FTagStyle {
    case solid
    case outlinedFilled
}

extension FTagStyle: CaseIterable {
    public static var allCases: [FTagStyle] = [
        .solid,
        .outlinedFilled
    ]
    
    public var displayName: String {
        switch self {
        case .solid:
            return "Solid"
        case .outlinedFilled:
            return "Outlined Filled"
        }
    }
}

public enum FTagSize {
    case large
    case medium
    case small
}

extension FTagSize: CaseIterable {
    public static var allCases: [FTagSize] = [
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

public enum FTagSizingMode {
    case fillContainer
    case hugContents
}

extension FTagSizingMode: CaseIterable {
    public static var allCases: [FTagSizingMode] = [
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

/// Tag with 24 appearances and optional ``XMark``
///
/// ``FTagStyle``:
/// - solid, outlinedFilled
///
/// ``FTagSize``:
/// - large, medium, small
///
/// ``FTagSizingMode``:
/// - fillContainer, hugContents
///
/// ```swift
/// FTag(
///    style: .outlinedFilled,
///    size: .medium,
///    sizingMode: .hugContents,
///    label: "Label",
///    color: .primaryAccent,
///    withXMark: true
/// )
///```
public struct FTag: View {
    private let style: FTagStyle
    private let size: FTagSize
    private let sizingMode: FTagSizingMode
    
    private let label: String
    private let color: Color
    
    private let withXMark: Bool
    
    public init(
        style: FTagStyle,
        size: FTagSize,
        sizingMode: FTagSizingMode,
        label: String, color: Color,
        withXMark: Bool
    ) {
        self.style = style
        self.size = size
        self.sizingMode = sizingMode
        self.label = label
        self.color = color
        self.withXMark = withXMark
    }
    
    /// Defines label font size based on ``FTagSize``
    /// - Returns: ``Font``
    private func getLabelFont() -> Font {
        switch size {
        case .large:
            return .titleLG
        case .medium:
            return .titleMD
        case .small:
            return .titleSM
        }
    }
    
    /// Defines ``XMark`` size based on ``FTagSize``
    /// - Returns: ``Font``
    private func getXMarkFont() -> Font {
        switch size {
        case .large:
            return .titleMD
        case .medium:
            return .bodyXL
        case .small:
            return .bodyMD
        }
    }
    
    /// Defines horizontal padding values based on ``FTagSize``
    /// - Returns: ``CGFloat``
    private func getHorizontalPaddings() -> CGFloat {
        switch size {
        case .large:
            return .paddingL
        case .medium:
            return .paddingM
        case .small:
            return .paddingS
        }
    }
    
    /// Defines vertical padding values based on ``FTagSize``
    /// - Returns: ``CGFloat``
    private func getVerticalPaddings() -> CGFloat {
        switch size {
        case .large:
            return .padding2XS
        case .medium:
            return .padding3XS
        case .small:
            return .padding4XS
        }
    }
    
    /// Defines spacing between ``Label`` and ``XMark`` based on ``FTagSize``
    /// - Returns: ``CGFloat``
    private func getGap() -> CGFloat {
        switch size {
        case .large:
            return .paddingS
        case .medium:
            return .paddingXS
        case .small:
            return .padding2XS
        }
    }
    
    /// Defines corner radius based on ``FTagSize``
    /// - Returns: ``CGFloat``
    private func getCornerRadius() -> CGFloat {
        switch size {
        case .large:
            return .radius2XS
        case .medium:
            return .radius3XS
        case .small:
            return .radius4XS
        }
    }
    
    /// Defines stroke width based on ``FTagSize``
    /// - Returns: ``CGFloat``
    private func getOutlineWidth() -> CGFloat {
        switch size {
        case .large:
            return 0.8
        case .medium:
            return 0.6
        case .small:
            return 0.4
        }
    }
    
    @ViewBuilder
    private var content: some View {
        switch style {
        case .solid:
            VStack {
                HStack(alignment: .center, spacing: getGap()) {
                    Text(label)
                        .font(getLabelFont())
                        .singleLineLimit()
                    if sizingMode == .fillContainer {
                        Spacer()
                    }
                    if withXMark {
                        Image(systemName: "xmark")
                            .font(getXMarkFont())
                    }
                }
                .foregroundStyle(.white)
                .paddings(
                    left: getHorizontalPaddings(),
                    right: getHorizontalPaddings(),
                    top: getVerticalPaddings(),
                    bottom: getVerticalPaddings()
                )
            }
            .background(Color(color))
            .cornerRadius(getCornerRadius())
        case .outlinedFilled:
            VStack {
                HStack(alignment: .center, spacing: getGap()) {
                    Text(label)
                        .font(getLabelFont())
                        .singleLineLimit()
                    if sizingMode == .fillContainer {
                        Spacer()
                    }
                    if withXMark {
                        Image(systemName: "xmark")
                            .font(getXMarkFont())
                    }
                }
                .foregroundStyle(color)
                .paddings(
                    left: getHorizontalPaddings(),
                    right: getHorizontalPaddings(),
                    top: getVerticalPaddings(),
                    bottom: getVerticalPaddings()
                )
            }
            .background(Color(color).opacity(0.1))
            .cornerRadius(getCornerRadius())
            .overlay(
                RoundedRectangle(cornerRadius: getCornerRadius())
                    .stroke(Color(color), lineWidth: getOutlineWidth())
            )
        }
    }
    
    public var body: some View {
        content
    }
}
