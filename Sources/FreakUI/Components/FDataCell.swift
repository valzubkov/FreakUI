//
//  FDataCell.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 18.03.2025.
//

import SwiftUI

public enum FDataCellType {
    case plain
    case withNavigation
}

extension FDataCellType: CaseIterable {
    public static var allCases: [FDataCellType] = [
        .plain,
        .withNavigation
    ]
    
    public var displayName: String {
        switch self {
        case .plain:
            return "Plain"
        case .withNavigation:
            return "With Navigation"
        }
    }
}

public enum FDataCellStyle {
    case plain
    case card
}

extension FDataCellStyle: CaseIterable {
    public static var allCases: [FDataCellStyle] = [
        .plain,
        .card
    ]
    
    public var displayName: String {
        switch self {
        case .plain:
            return "Plain"
        case .card:
            return "Card"
        }
    }
}

public enum FDataCellSize {
    case large
    case medium
    case small
}

extension FDataCellSize: CaseIterable {
    public static var allCases: [FDataCellSize] = [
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

public enum FDataCellSizingMode {
    case fillContainer
    case hugContents
}

extension FDataCellSizingMode: CaseIterable {
    public static var allCases: [FDataCellSizingMode] = [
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

/// Data cell with 2 types and 12 appearances
///
/// ``FDataCellType``:
/// - plain, withNavigation
///
/// ``FDataCellStyle``:
/// - plain, card
///
/// ``FDataCellSize``:
/// - large, medium, small
///
/// ``FDataCellSizingMode``:
/// - hugContents, fillCOntainer
///
/// > Note:
/// ``FDataCell`` can navigate to the view. In that case, choose the intializer with ``navigateTo`` option.
///
/// ```swift
/// FDataCell(
///    type: .plain,
///    style: .card,
///    size: .medium,
///    sizingMode: .fillContainer,
///    value: .int(500),
///    shortentValue: true,
///    valueColor: .primaryAccent,
///    height: 200,
///    label1: "EUR",
///    label1Color: .primaryFont,
///    label2: "Spent",
///    label2Color: .secondaryFont,
///    backgroundColor: .tertiaryBackground
/// )
///```
///
///```swift
/// FDataCell(
///    type: .withNavigation,
///    style: .plain,
///    size: .large,
///    sizingMode: .hugContents,
///    value: .int(12),
///    shortentValue: false,
///    valueColor: .primaryAccent,
///    height: 120,
///    label1: "USD",
///    label1Color: .primaryFont,
///    label2: "Earned",
///    label2Color: .secondaryFont,
///    backgroundColor: .secondaryBackground,
///    navigateTo: {
///        //
///    },
///    isDisabled: false
/// )
///```
public struct FDataCell: View {
    private let type: FDataCellType
    private let style: FDataCellStyle
    private let size: FDataCellSize
    private let sizingMode: FDataCellSizingMode
    
    private let value: FValueType
    private let shortenValue: Bool
    private let valueColor: Color
    
    private let label1: String
    private let label1Color: Color
    
    private let label2: String?
    private let label2Color: Color?
    
    private let backgroundColor: Color
    private let height: CGFloat?
    
    private let navigateTo: (() -> Void)?
    private let isDisabled: Bool?
    
    /// For ``withNavigation`` type of ``FDataCellType``
    public init(
        type: FDataCellType,
        style: FDataCellStyle,
        size: FDataCellSize,
        sizingMode: FDataCellSizingMode,
        value: FValueType,
        shortentValue: Bool,
        valueColor: Color,
        height: CGFloat? = nil,
        label1: String,
        label1Color: Color,
        label2: String? = nil,
        label2Color: Color? = nil,
        backgroundColor: Color,
        navigateTo: @escaping () -> Void,
        isDisabled: Bool?
    ) {
        self.type = type
        self.style = style
        self.size = size
        self.sizingMode = sizingMode
        self.value = value
        self.shortenValue = shortentValue
        self.valueColor = valueColor
        self.height = height
        self.label1 = label1
        self.label1Color = label1Color
        self.label2 = label2
        self.label2Color = label2Color
        self.backgroundColor = backgroundColor
        self.navigateTo = navigateTo
        self.isDisabled = isDisabled
    }
    
    /// For ``plain`` type of ``FDataCellType``
    public init(
        type: FDataCellType,
        style: FDataCellStyle,
        size: FDataCellSize,
        sizingMode: FDataCellSizingMode,
        value: FValueType,
        shortentValue: Bool,
        valueColor: Color,
        height: CGFloat? = nil,
        label1: String,
        label1Color: Color,
        label2: String? = nil,
        label2Color: Color? = nil,
        backgroundColor: Color
    ) {
        self.type = type
        self.style = style
        self.size = size
        self.sizingMode = sizingMode
        self.value = value
        self.shortenValue = shortentValue
        self.valueColor = valueColor
        self.height = height
        self.label1 = label1
        self.label1Color = label1Color
        self.label2 = label2
        self.label2Color = label2Color
        self.backgroundColor = backgroundColor
        self.navigateTo = nil
        self.isDisabled = nil
    }
    
    /// Defines an appropriate value type for value of based on ``FValueType``
    /// - Returns: ``String``
    private func getValue() -> String {
        if shortenValue {
            return value.formattedValue()
        }
        return value.plainValue()
    }
    
    /// Defines value font size based on ``FDataCellSize``
    /// - Returns: ``Font``
    private func getValueFont() -> Font {
        switch size {
        case .small:
            return .numberXS
        case .medium:
            return .numberMD
        case .large:
            return .numberMD
        }
    }
    
    /// Defines label font size based on ``FDataCellSize``
    /// - Returns: ``Font``
    private func getLabelFont() -> Font {
        switch size {
        case .small:
            return .captionSM
        case .medium:
            return .captionMD
        case .large:
            return .captionLG
        }
    }
    
    /// Defines padding size between the value and the label based on ``FDataCellSize``
    /// - Returns: ``CGFloat``
    private func getVerticalPadding() -> CGFloat {
        switch size {
        case .small:
            return .padding3XS
        case .medium:
            return .padding2XS
        case .large:
            return .paddingXS
        }
    }
    
    /// Defines padding size between two labels based on ``FDataCellSize``
    /// - Returns: ``CGFloat``
    private func getLabelsPadding() -> CGFloat {
        switch size {
        case .small:
            return .padding3XS
        case .medium:
            return .padding2XS
        case .large:
            return .paddingXS
        }
    }
    
    /// Defines padding sizes between the content and horizontal sides of the cell based on ``FDataCellSize``, returns ``0`` for ``.fillContainer`` option of ``FDataCellSizingMode``
    /// - Returns: ``CGFloat``
    private func getHorizontalPaddings() -> CGFloat {
        switch sizingMode {
        case .fillContainer:
            switch size {
            case .small:
                return .paddingNone
            case .medium:
                return .paddingNone
            case .large:
                return .paddingNone
            }
        case .hugContents:
            switch size {
            case .small:
                return .paddingXS
            case .medium:
                return .paddingS
            case .large:
                return .paddingM
            }
        }
    }
    
    /// Defines padding sizes between the content and vertical sides of the cell based on ``FDataCellSize``
    /// - Returns: ``CGFloat``
    private func getVerticalPaddings() -> CGFloat {
        switch size {
        case .small:
            return .padding2XS
        case .medium:
            return .paddingXS
        case .large:
            return .paddingS
        }
    }
    
    /// Defines corner radius of the cell based on ``FDataCellSize``
    /// - Returns: ``CGFloat``
    private func getCornerRadius() -> CGFloat {
        switch size {
        case .small:
            return .radius4XS
        case .medium:
            return .radius3XS
        case .large:
            return .radius2XS
        }
    }
    
    /// Main cell content with or without spacers based on ``FDataCellSizingMode``
    @ViewBuilder
    private var cellContent: some View {
        HStack {
            if sizingMode == .fillContainer {
                Spacer()
            }
            VStack(alignment: .center, spacing: getVerticalPadding()) {
                Text(getValue())
                    .font(getValueFont())
                    .foregroundStyle(valueColor)
                
                HStack(spacing: getLabelsPadding()) {
                    Text(label1)
                        .font(getLabelFont())
                        .foregroundColor(label1Color)
                    if let label2, let label2Color  {
                        Text(label2)
                            .font(getLabelFont())
                            .foregroundColor(label2Color)
                    }
                }
            }
            if sizingMode == .fillContainer {
                Spacer()
            }
        }
    }
    
    /// Applies an appropriate style for the cell based on ``FDataCellStyle``
    @ViewBuilder
    private var cell: some View {
        switch style {
        case .plain:
            cellContent
                .frame(height: height)
                .asBlock(
                    topPadding: getVerticalPaddings(),
                    leftPadding: getHorizontalPaddings(),
                    rightPadding: getHorizontalPaddings(),
                    bottomPadding: getVerticalPaddings(),
                    cornerRadius: getCornerRadius(),
                    backgroundColor: backgroundColor,
                    strokeColor: .clear,
                    lineWidth: 0,
                    strokeSides: [.all]
                )
        case .card:
            cellContent
                .frame(height: height)
                .asCard(
                    topPadding: getVerticalPaddings(),
                    leftPadding: getHorizontalPaddings(),
                    rightPadding: getHorizontalPaddings(),
                    bottomPadding: getVerticalPaddings(),
                    cornerRadius: getCornerRadius(),
                    backgroundColor: backgroundColor,
                    shadowOpacity: 0.1
                )
        }
    }
    
    public var body: some View {
        if type == .withNavigation {
            Button {
                navigateTo?()
            } label: {
                cell
            }
            .disabled(isDisabled ?? false)
        } else {
            cell
        }
    }
}
