//
//  FWrapper.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 16.02.2025.
//

import SwiftUI

public enum FWrapperSize {
    case large
    case medium
    case small
}

extension FWrapperSize: CaseIterable {
    nonisolated(unsafe) public static var allCases: [FWrapperSize] = [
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


/// Container for the bullet point
///
///  > Warning:
/// This object is expected to be deprecated in the future, use with caution. Migration instructions will be provided in the release notes.
public struct FStepWrapper<Content: View>: View {
    private let step: Int
    private let title: String
    private let subtitle: String
    private let content: Content
    
    public init(
        step: Int,
        title: String,
        subtitle: String,
        @ViewBuilder content: () -> Content
    ) {
        self.step = step
        self.title = title
        self.subtitle = subtitle
        self.content = content()
    }
    
    public var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack(alignment: .center, spacing: 8) {
                StepCounter(step: step)
                FTitleGroup(
                    type: .plain,
                    size: .medium,
                    titleLabel: title,
                    subtitleLabel: subtitle
                )
            }
            content
        }
        .paddings(left: 16, right: 16, top: 0, bottom: 0)
    }
}

/// Container for the line of text information
///
///  > Warning:
/// This object is expected to be deprecated in the future, use with caution. Migration instructions will be provided in the release notes.
public struct FInfoWrapper: View {
    private let text: String
    
    public init(
        text: String
    ) {
        self.text = text
    }
    
    public var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Image(systemName: "questionmark.circle.fill")
                .font(FreakFontResolver.iconFont(pointSize: 17, weight: .regular))
                    .foregroundStyle(.secondaryFont)
            Text(text)
                .font(.bodyM(weight: .regular))
                .foregroundStyle(.primaryFont)
        }
        .asBlock(
            topPadding: 16,
            leftPadding: 16,
            rightPadding: 16,
            bottomPadding: 16,
            cornerRadius: 4,
            backgroundColor: .secondaryBackground,
            strokeColor: .clear,
            lineWidth: 0
        )
    }
}

/// Container for the toggle
///
///  > Warning:
/// This object is expected to be deprecated in the future, use with caution. Migration instructions will be provided in the release notes.
public struct FToggleWrapper<Content: View>: View {
    private let toggleLabel: String
    private let content: Content
    
    public init(
        toggleLabel: String,
        @ViewBuilder content: () -> Content
    ) {
        self.toggleLabel = toggleLabel
        self.content = content()
    }
    
    public var body: some View {
        HStack {
            Text(toggleLabel)
            Spacer()
            content
                .labelsHidden()
                .toggleStyle(SwitchToggleStyle(tint: .primaryAccent))
        }
    }
}

/// Container for the picker
///
///  > Warning:
/// This object is expected to be deprecated in the future, use with caution. Migration instructions will be provided in the release notes.
public struct FPickerWrapper<Content: View, Style: PickerStyle>: View {
    private let pickerStyle: Style
    private let toggleLabel: String
    private let size: FWrapperSize
    private let content: Content
    
    public init(
        pickerStyle: Style,
        toggleLabel: String,
        size: FWrapperSize,
        @ViewBuilder content: () -> Content
    ) {
        self.pickerStyle = pickerStyle
        self.toggleLabel = toggleLabel
        self.size = size
        self.content = content()
    }
    
    public func getFontSize() -> Font {
        switch size {
        case .small:
            return .bodyM(weight: .regular)
        case .medium:
            return .bodyM(weight: .medium)
        case .large:
            return .bodyL(weight: .medium)
        }
    }
    
    public var body: some View {
        HStack(alignment: .center) {
            Text(toggleLabel)
                .foregroundColor(.secondaryFont)
                .font(getFontSize())

            Spacer()

            content
                .pickerStyle(pickerStyle)
                .labelsHidden()
                .tint(.primaryAccent)
        }
    }
}

/// Container for the disclosure group
///
///  > Warning:
/// This object is expected to be deprecated in the future, use with caution. Migration instructions will be provided in the release notes.
public struct FDisclosureGroupWrapper<Content: View>: View {
    private let title: String
    private let content: Content
    
    public init(
        title: String,
        @ViewBuilder content: () -> Content
    ) {
        self.title = title
        self.content = content()
    }
    
    public var body: some View {
        DisclosureGroup(title) {
            VStack(alignment: .leading) {
                content
                .paddings(left: 0, right: 0, top: 8, bottom: 8)
            }
        }
    }
}

#if os(iOS)

/// Container for the wheel style Picker with a title on top
///
///  > Warning:
/// This object is expected to be deprecated in the future, use with caution. Migration instructions will be provided in the release notes.
public struct FVerticalWheelPicker: View {
    @Binding var value: Int
    private let label: String
    private let range: Int
    private let height: CGFloat
    
    public init(
        value: Binding<Int>,
        label: String,
        range: Int,
        height: CGFloat
    ) {
        self._value = value
        self.label = label
        self.range = range
        self.height = height
    }
    
    @ViewBuilder
    public var labelPlacement: some View {
        HStack(alignment: .center) {
            Spacer()
            Text(label.uppercased())
                .font(.labelM(weight: .regular))
                .singleLineLimit()
            Spacer()
        }
    }
    
    public var body: some View {
        VStack(alignment: .leading, spacing: .padding4XS) {
            labelPlacement
            Picker(label, selection: $value) {
                ForEach(1 ... range, id: \.self) {
                    Text("\($0)")
                }
            }
            .pickerStyle(.wheel)
            .frame(height: height)
        }
    }
}

#endif
