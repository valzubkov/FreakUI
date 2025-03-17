//
//  ToolbarItems.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 01.12.2024.
//

import SwiftUI

// MARK: - Actions in the Toolbar
// Commonly used toolbar actions

/// For save, add
public struct ToolbarAccept: View {
    @Environment(\.isEnabled) private var isEnabled: Bool
    
    let text: String
    let onPressed: () -> Void
    
    public init(
        text: String,
        onPressed: @escaping () -> Void
    ) {
        self.text = text
        self.onPressed = onPressed
    }
    
    public var body: some View {
        VStack {
            Button(action: onPressed) {
                Text(text)
                    .foregroundStyle(isEnabled ? .primaryAccent : Color.primaryAccent.opacity(0.3))
            }
            .disabled(!isEnabled)
        }
    }
}

/// For dismiss
public struct ToolbarDismiss: View {
    let text: String
    let onPressed: () -> Void
    
    public init(
        text: String,
        onPressed: @escaping () -> Void
    ) {
        self.text = text
        self.onPressed = onPressed
    }
    
    public var body: some View {
        VStack {
            Button {
                onPressed()
            } label: {
                Text(text)
                    .foregroundStyle(.primaryAccent)
            }
        }
    }
}
