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
    
    @ViewBuilder
    private var content: some View {
        switch type {
        case .plain:
            switch size {
            case .large:
                VStack(spacing: 6) {
                    FTitle(
                        style: .title,
                        type: .plain,
                        size: .large,
                        uppercased: false,
                        color: .primaryFont,
                        label: titleLabel
                    )
                    FTitle(
                        style: .subtitle,
                        type: .plain,
                        size: .medium,
                        uppercased: false,
                        color: .secondaryFont,
                        label: subtitleLabel
                    )
                }
            case .medium:
                VStack(spacing: 4) {
                    FTitle(
                        style: .title,
                        type: .plain,
                        size: .medium,
                        uppercased: false,
                        color: .primaryFont,
                        label: titleLabel
                    )
                    FTitle(
                        style: .subtitle,
                        type: .plain,
                        size: .small,
                        uppercased: false,
                        color: .secondaryFont,
                        label: subtitleLabel
                    )
                }
            }
        case .withNavigation:
            switch size {
            case .large:
                VStack(spacing: 4) {
                    FTitle(
                        style: .title,
                        type: .withNavigation,
                        size: .large,
                        uppercased: false,
                        color: .primaryFont,
                        label: titleLabel
                    )
                    FTitle(
                        style: .subtitle,
                        type: .plain,
                        size: .medium,
                        uppercased: false,
                        color: .secondaryFont,
                        label: subtitleLabel
                    )
                }
            case .medium:
                VStack(spacing: 2) {
                    FTitle(
                        style: .title,
                        type: .withNavigation,
                        size: .medium,
                        uppercased: false,
                        color: .primaryFont,
                        label: titleLabel
                    )
                    FTitle(
                        style: .subtitle,
                        type: .plain,
                        size: .small,
                        uppercased: false,
                        color: .secondaryFont,
                        label: subtitleLabel
                    )
                }
            }
        }
    }
    
    public var body: some View {
        content
    }
}
