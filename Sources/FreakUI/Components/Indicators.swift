//
//  Indicators.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 15.12.2024.
//

import SwiftUI

public enum SessionStatusIndicatorStates {
    case active
    case finished
}

public enum SessionStatusIndicatorStyle {
    case text
    case badge
}

/// Indicator of the status of the session
///
///  > Warning:
/// This object is expected to be deprecated in the future, use with caution. Migration instructions will be provided in the release notes.
public struct SessionStatusIndicator: View {
    private let style: SessionStatusIndicatorStyle
    private let state: SessionStatusIndicatorStates
    
    public init(
        style: SessionStatusIndicatorStyle,
        state: SessionStatusIndicatorStates
    ) {
        self.style = style
        self.state = state
    }
    
    @ViewBuilder
    private var content: some View {
        switch style {
        case .text:
            switch state {
            case .active:
                HStack(alignment: .center, spacing: 6) {
                    Text("Active")
                        .font(.captionL(weight: .semibold))

                    Ellipse()
                        .frame(width: 12, height: 12)
                }
                .foregroundStyle(.primaryGreen)
            case .finished:
                HStack(alignment: .center, spacing: 6) {
                    Text("Finished")
                        .font(.captionL(weight: .semibold))

                    Ellipse()
                        .frame(width: 12, height: 12)
                }
                .foregroundStyle(.primaryAccent)
            }
        case .badge:
            switch state {
            case .active:
                HStack {
                    Text("Active")
                        .font(.captionL(weight: .semibold))
                        .foregroundStyle(.white)
                        .paddings(left: 8, right: 8, top: 4, bottom: 4)
                }
//                .cornerRadius(2, corners: .allCorners)
                .background(.primaryGreen)
            case .finished:
                HStack {
                    Text("Finished")
                        .font(.captionL(weight: .semibold))
                        .foregroundStyle(.white)
                        .paddings(left: 8, right: 8, top: 4, bottom: 4)
                }
//                .cornerRadius(2, corners: .allCorners)
                .background(.primaryAccent)
            }
        }
    }
    
    public var body: some View {
        content
    }
}

public enum WordStatusIndicatorStates {
    case learned
    case difficult
}

public enum WordStatusIndicatorStyle {
    case icon
    case text
}

/// Indicator of the status of a word
///
///  > Warning:
/// This object is expected to be deprecated in the future, use with caution. Migration instructions will be provided in the release notes.
public struct WordStatusIndictor: View {
    private let style: WordStatusIndicatorStyle
    private let status: WordStatusIndicatorStates
    
    public init(
        style: WordStatusIndicatorStyle,
        status: WordStatusIndicatorStates
    ) {
        self.style = style
        self.status = status
    }
    
    @ViewBuilder
    private var content: some View {
        switch style {
        case .icon:
            switch status {
            case .learned:
                Image(systemName: "checkmark.seal.fill")
                    .font(.icon2XS(weight: .regular))
                    .foregroundStyle(.primaryGreen)
            case .difficult:
                Image(systemName: "exclamationmark.circle.fill")
                    .font(.icon2XS(weight: .regular))
                    .foregroundStyle(.primaryRed)
            }
        case .text:
            switch status {
            case .learned:
                HStack {
                    Text("Mastered")
                        .font(.captionXS(weight: .semibold))
                        .paddings(left: 6, right: 6, top: 2, bottom: 2)
                        .foregroundStyle(.white)
                }
                .background(.primaryGreen)
                .cornerRadius(2)
            case .difficult:
                HStack {
                    Text("D")
                        .font(.captionXS(weight: .semibold))
                        .paddings(left: 6, right: 6, top: 2, bottom: 2)
                        .foregroundStyle(.primaryRed)
                }
                .background(.primaryRed)
                .cornerRadius(2)
            }
        }
    }
    
    public var body: some View {
        content
    }
}
