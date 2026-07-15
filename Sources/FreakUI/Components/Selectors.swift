//
//  Selectors.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 09.03.2025.
//

import SwiftUI

/// Row that allows to be selected
///
///  > Warning:
/// This object is expected to be deprecated in the future, use with caution. Migration instructions will be provided in the release notes.
public struct SelectionRow: View {
    private let label: String
    private let isSelected: Bool
    private let toggleSelection: () -> Void
    
    public init(
        label: String,
        isSelected: Bool,
        toggleSelection: @escaping () -> Void
    ) {
        self.label = label
        self.isSelected = isSelected
        self.toggleSelection = toggleSelection
    }

    public var body: some View {
        Button(action: toggleSelection) {
            HStack {
                Image(systemName: isSelected ? "checkmark.circle.fill" : "circle")
                    .foregroundColor(isSelected ? .primaryAccent : .secondaryFont)
                Spacer().frame(width: 16)
                Text(label)
                Spacer()
            }
        }
        .buttonStyle(.plain)
    }
}

public enum FSelectorSize {
    case large
    case medium
    case small
}

public enum FSelectorSizingMode {
    case hugContents
    case fillContainer
}

/// Checkbox or radiobutton selector
///
///  > Warning:
/// This object is expected to be deprecated in the future, use with caution. Migration instructions will be provided in the release notes.
public struct FSelector: View {
    private let size: FSelectorSize
    private let sizingMode: FSelectorSizingMode
    private let selectorLabel: String
    private let customColor: Color?
    private let selection: Bool
    private let toggleSelection: () -> Void
    
    public init(
        size: FSelectorSize,
        sizingMode: FSelectorSizingMode,
        selectorLabel: String,
        customColor: Color? = nil,
        selection: Bool,
        toggleSelection: @escaping () -> Void
    ) {
        self.size = size
        self.sizingMode = sizingMode
        self.selectorLabel = selectorLabel
        self.customColor = customColor
        self.selection = selection
        self.toggleSelection = toggleSelection
    }
    
    private func getLabelFont() -> Font {
        switch size {
        case .small:
            return .bodyM(weight: .regular)
        case .medium:
            return .bodyL(weight: .medium)
        case .large:
            return .bodyXL(weight: .regular)
        }
    }
    
    private func getGap() -> CGFloat {
        switch size {
        case .small:
            return .padding3XS
        case .medium:
            return .padding2XS
        case .large:
            return .paddingXS
        }
    }
    
    private func getColor() -> Color {
        if let customColor {
            return customColor
        } else {
            return .primaryAccent
        }
    }
    
    public var body: some View {
        Button {
            toggleSelection()
        } label: {
            HStack(spacing: getGap()) {
                Image(systemName: selection ? "checkmark.circle.fill" : "circle")
                    .foregroundColor(selection ? getColor() : .secondaryFont)
                Text(selectorLabel)
                    .font(getLabelFont())
                    .foregroundColor(selection ? getColor() : .secondaryFont)
                if sizingMode == .fillContainer {
                    Spacer()
                }
            }
        }
        .buttonStyle(.plain)
    }
}
