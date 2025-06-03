//
//  AdditionalContainers.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 21.12.2024.
//

import SwiftUI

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

public struct TextEditorBlock: ViewModifier {
    public init() {}
    
    public func body(content: Content) -> some View {
        content
            .font(.bodyMD)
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
