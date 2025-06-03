//
//  FEmptyView.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 20.05.2025.
//

import SwiftUI

public enum FEmptyViewType {
    case plain
    case withAction
}

extension FEmptyViewType: CaseIterable {
    public static var allCases: [FEmptyViewType] = [
        .plain,
        .withAction
    ]
    
    public var displayName: String {
        switch self {
        case .plain:
            return "Plain"
        case .withAction:
            return "With action"
        }
    }
}

public enum FEmptyViewSize {
    case large
    case medium
    case small
}

extension FEmptyViewSize: CaseIterable {
    public static var allCases: [FEmptyViewSize] = [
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

public enum FEmptyViewVerticalSizingMode {
    case hugContents
    case fillContainer
}

extension FEmptyViewVerticalSizingMode: CaseIterable {
    public static var allCases: [FEmptyViewVerticalSizingMode] = [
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

public enum FEmptyViewStyle {
    case plain
    case card
    case block
    case frame
}

/// Placeholder with 12 appearances
///
/// ``FEmptyViewType``:
/// - plain, witAction
///
/// ``FEmptyViewSize``:
/// - large, medium, small
///
/// ``FEmptyViewStyle``:
/// - plain, card, block, frame
///
/// ``FDataCellSizingMode``:
/// - hugContents, fillCOntainer
///
/// > Note:
/// ``FEmptyView`` can have an action button to the view. In that case, choose the intializer with ``action`` option and set ``FEmptyViewType`` to ``.withAction``
///
/// ```swift
/// FEmptyView(
///    type: .plain,
///    size: .small,
///    style: .card,
///    verticalSizingMode: .fillContainer,
///    title: "No data",
///    subtitle: "Start adding data",
///    icon: "chart.bar.xaxis",
///    backgroundColor: .secondaryBackground
/// )
///```
///
///```swift
/// FEmptyView(
///    type: .withAction,
///    size: .small,
///    style: .card,
///    verticalSizingMode: .fillContainer,
///    title: "No data",
///    subtitle: "Start adding data",
///    icon: "chart.bar.xaxis",
///    backgroundColor: .secondaryBackground,
///    strokeColor: .secondaryFont,
///    buttonStyle: .primary,
///    buttonLabel: "Add data"
/// ) {
///    //
/// }
///```
public struct FEmptyView: View {
    private let type: FEmptyViewType
    private let size: FEmptyViewSize
    private let style: FEmptyViewStyle
    private let verticalSizingMode: FEmptyViewVerticalSizingMode
    private let title: String
    private let subtitle: String
    private let icon: String
    private let backgroundColor: Color
    private let strokeColor: Color?
    private let buttonStyle: FButtonStyle?
    private let buttonLabel: String?
    private let action: (() -> Void)?
    
    /// For ``plain`` type of ``FEmptyViewType``
    public init(
        type: FEmptyViewType,
        size: FEmptyViewSize,
        style: FEmptyViewStyle,
        verticalSizingMode: FEmptyViewVerticalSizingMode,
        title: String,
        subtitle: String,
        icon: String,
        backgroundColor: Color,
        strokeColor: Color? = nil
    ) {
        self.type = type
        self.size = size
        self.style = style
        self.verticalSizingMode = verticalSizingMode
        self.title = title
        self.subtitle = subtitle
        self.icon = icon
        self.backgroundColor = backgroundColor
        self.strokeColor = strokeColor
        self.buttonStyle = nil
        self.buttonLabel = nil
        self.action = nil
    }
    
    /// For ``withAction`` type of ``FEmptyViewType``
    public init(
        type: FEmptyViewType,
        size: FEmptyViewSize,
        style: FEmptyViewStyle,
        verticalSizingMode: FEmptyViewVerticalSizingMode,
        title: String,
        subtitle: String,
        icon: String,
        backgroundColor: Color,
        strokeColor: Color? = nil,
        buttonStyle: FButtonStyle?,
        buttonLabel: String?,
        action: @escaping () -> Void
    ) {
        self.type = type
        self.size = size
        self.style = style
        self.verticalSizingMode = verticalSizingMode
        self.title = title
        self.subtitle = subtitle
        self.icon = icon
        self.backgroundColor = backgroundColor
        self.strokeColor = strokeColor
        self.buttonStyle = buttonStyle
        self.buttonLabel = buttonLabel
        self.action = action
    }
    
    /// Defines the container size based on ``FEmptyViewSize``
    /// - Returns: ``FContainerSize``
    private func getContainerSize() -> FContainerSize {
        switch size {
        case .small:
            return .small
        case .medium:
            return .medium
        case .large:
            return .large
        }
    }
    
    /// Defines the title font size based on ``FEmptyViewSize``
    /// - Returns: ``Font``
    private func getTitleFont() -> Font {
        switch size {
        case .small:
            return .titleSM
        case .medium:
            return .titleMD
        case .large:
            return .titleLG
        }
    }
    
    /// Defines the subtitle font size based on ``FEmptyViewSize``
    /// - Returns: ``Font``
    private func getSubtitleFont() -> Font {
        switch size {
        case .small:
            return .bodySM
        case .medium:
            return .bodyMD
        case .large:
            return .bodyLG
        }
    }
    
    /// Defines the icon font size based on ``FEmptyViewSize``
    /// - Returns: ``Font``
    private func getIconFont() -> CGFloat {
        switch size {
        case .small:
            return 32
        case .medium:
            return 42
        case .large:
            return 44
        }
    }
    
    /// Defines the padding size between the icon and title based on ``FEmptyViewSize``
    /// - Returns: ``Font``
    private func getIconPadding() -> CGFloat {
        switch size {
        case .small:
            return .paddingM
        case .medium:
            return .paddingL
        case .large:
            return .paddingXL
        }
    }
    
    /// Defines the padding size between the title and subtitle based on ``FEmptyViewSize``
    /// - Returns: ``Font``
    private func getTitlePadding() -> CGFloat {
        switch size {
        case .small:
            return .padding3XS
        case .medium:
            return .padding2XS
        case .large:
            return .paddingXS
        }
    }
    
    /// Defines the button size based on ``FEmptyViewSize``
    /// - Returns: ``FButtonSize``
    private func getButtonSize() -> FButtonSize {
        switch size {
        case .large:
            return .large
        case .medium:
            return .medium
        case .small:
            return .small
        }
    }
    
    /// Defines the padding for the action button based on ``FEmptyViewSize``
    /// - Returns: ``Font``
    private func getButtonPadding() -> CGFloat {
        switch size {
        case .small:
            return .paddingS
        case .medium:
            return .paddingL
        case .large:
            return .paddingXL
        }
    }
    
    @ViewBuilder
    private var actionButton: some View {
        if type == .withAction {
            if let buttonStyle, let buttonLabel {
                FButton(
                    style: buttonStyle,
                    size: getButtonSize(),
                    sizingMode: .hugContents,
                    title: buttonLabel,
                    paddings: getButtonPadding()
                ) {
                    action?()
                }
            } else if let buttonLabel {
                FButton(
                    style: .primary,
                    size: getButtonSize(),
                    sizingMode: .hugContents,
                    title: buttonLabel,
                    paddings: getButtonPadding()
                ) {
                    action?()
                }
            }
        }
    }
    
    /// Main content fof the ``FEmptyView``
    @ViewBuilder
    private var content: some View {
        VStack(alignment: .center, spacing: getIconPadding()) {
            Image(systemName: icon)
                .font(.system(size: getIconFont(), weight: .bold, design: .default))
                .foregroundStyle(.primaryFont.opacity(0.2))
            
            VStack(alignment: .center, spacing: getTitlePadding()) {
                Text(title)
                    .multilineTextAlignment(.center)
                    .font(getTitleFont())
                    .foregroundStyle(.primaryFont)
                Text(subtitle)
                    .multilineTextAlignment(.center)
                    .font(getSubtitleFont())
                    .foregroundStyle(.secondaryFont)
            }
            
            actionButton
        }
    }
    
    /// Content wrapper for ``.frame`` style of ``FEmptyViewStyle``
    @ViewBuilder
    private var asFrame: some View {
        if let strokeColor = strokeColor {
            FContainer(
                style: .frame,
                size: getContainerSize(),
                sizingMode: .fillContainer,
                alignment: .center,
                backgroundColor: backgroundColor,
                strokeColor: strokeColor
            ) {
                VStack {
                    if verticalSizingMode == .fillContainer {
                        Spacer()
                    }
                    content
                    if verticalSizingMode == .fillContainer {
                        Spacer()
                    }
                }
            }
        } else {
            FContainer(
                style: .frame,
                size: getContainerSize(),
                sizingMode: .fillContainer,
                alignment: .center,
                backgroundColor: backgroundColor,
                strokeColor: .secondaryFont
            ) {
                VStack {
                    if verticalSizingMode == .fillContainer {
                        Spacer()
                    }
                    content
                    if verticalSizingMode == .fillContainer {
                        Spacer()
                    }
                }
            }
        }
    }
    
    /// Content wrapper for ``.block`` style of ``FEmptyViewStyle``
    @ViewBuilder
    private var asBlock: some View {
        FContainer(
            style: .block,
            size: getContainerSize(),
            sizingMode: .fillContainer,
            alignment: .center,
            backgroundColor: backgroundColor
        ) {
            VStack {
                if verticalSizingMode == .fillContainer {
                    Spacer()
                }
                content
                if verticalSizingMode == .fillContainer {
                    Spacer()
                }
            }
        }
    }
    
    /// Content wrapper for ``.card`` style of ``FEmptyViewStyle``
    @ViewBuilder
    private var asCard: some View {
        FContainer(
            style: .card,
            size: getContainerSize(),
            sizingMode: .fillContainer,
            alignment: .center,
            backgroundColor: backgroundColor
        ) {
            VStack {
                if verticalSizingMode == .fillContainer {
                    Spacer()
                }
                content
                if verticalSizingMode == .fillContainer {
                    Spacer()
                }
            }
        }
    }
    
    @ViewBuilder
    private var contentPlacement: some View {
        switch style {
        case .plain:
            content
        case .card:
            asCard
        case .block:
            asBlock
        case .frame:
            asFrame
        }
    }

    public var body: some View {
        contentPlacement
    }
}
