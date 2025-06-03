//
//  FTitleGroup.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 16.02.2025.
//

import SwiftUI

public enum FTitleGroupType {
    case plain
    case withNavigation
}

public enum FTitleGroupSize {
    case large
    case medium
}

/// Group of title and subtitle with 2 types and 2 sizes
///
/// ``FTitleGroupType``:
/// - plain, withNavigation
///
/// ``FTitleGroupSize``:
/// - large, medium
///
/// ```swift
/// FTitleGroup(
///    type: .plain,
///    size: .medium,
///    titleLabel: ""Title,
///    subtitleLabel: "Subtitle",
/// )
///```
public struct FTitleGroup: View {
    private let type: FTitleGroupType
    private let size: FTitleGroupSize
    private let titleLabel: String
    private let subtitleLabel: String
    
    public init(
        type: FTitleGroupType,
        size: FTitleGroupSize,
        titleLabel: String,
        subtitleLabel: String
    ) {
        self.type = type
        self.size = size
        self.titleLabel = titleLabel
        self.subtitleLabel = subtitleLabel
    }
    
    /// Defines verticval padding size based on ``FTitleGroupSize``
    /// - Returns: ``CGFloat``
    private func getVerticalPadding() -> CGFloat {
        switch type {
        case .plain:
            switch size {
            case .large:
                return .padding3XS
            case .medium:
                return .padding4XS
            }
        case .withNavigation:
            switch size {
            case .large:
                return .padding3XS
            case .medium:
                return .padding4XS
            }
        }
    }
    
    /// Defines ``FTitle`` size for ``titleLabel`` based on ``FTitleGroupSize``
    /// - Returns: ``FTitleSize``
    private func getTitleSize() -> FTitleSize {
        switch size {
        case .large:
            return .large
        case .medium:
            return .medium
        }
    }
    
    /// Defines ``FTitle`` size for ``subtitleLabel`` based on ``FTitleGroupSize``
    /// - Returns: ``FTitleSize``
    private func getSubtitleSize() -> FTitleSize {
        switch size {
        case .large:
            return .medium
        case .medium:
            return .small
        }
    }
    
    @ViewBuilder
    private var content: some View {
        switch type {
        case .plain:
            VStack(spacing: getVerticalPadding()) {
                FTitle(
                    style: .title,
                    type: .plain,
                    size: getTitleSize(),
                    uppercased: false,
                    label: titleLabel,
                    labelColor: .primaryFont
                )
                FTitle(
                    style: .subtitle,
                    type: .plain,
                    size: getSubtitleSize(),
                    uppercased: false,
                    label: subtitleLabel,
                    labelColor: .secondaryFont
                )
            }
        case .withNavigation:
            VStack(spacing: getVerticalPadding()) {
                FTitle(
                    style: .title,
                    type: .withNavigation,
                    size: getTitleSize(),
                    uppercased: false,
                    label: titleLabel,
                    labelColor: .primaryFont
                )
                FTitle(
                    style: .subtitle,
                    type: .plain,
                    size: getSubtitleSize(),
                    uppercased: false,
                    label: subtitleLabel,
                    labelColor: .secondaryFont
                )
            }
        }
    }
    
    public var body: some View {
        content
    }
}
