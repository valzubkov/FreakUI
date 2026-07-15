//
//  AdditionalContainers.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 21.12.2024.
//

import SwiftUI

/// Container for the information
///
///  > Warning:
/// This object is expected to be deprecated in the future, use with caution. Migration instructions will be provided in the release notes.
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
                lineWidth: 0
            )
    }
}

/// Container for the text editor
///
///  > Warning:
/// This object is expected to be deprecated in the future, use with caution. Migration instructions will be provided in the release notes.
public struct TextEditorBlock: ViewModifier {
    public init() {}
    
    public func body(content: Content) -> some View {
        content
            .font(.bodyM(weight: .regular))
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
                lineWidth: 0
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
