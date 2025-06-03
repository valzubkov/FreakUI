//
//  ToolbarItems.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 01.12.2024.
//

import SwiftUI

/// Button for the `Toolbar`, that accepts the changes in the 'sheet'
///
///  > Important:
/// This object is expected to be updated and restructured in the future, use with caution.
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

/// Button for the `Toolbar`, that dismisses the 'sheet'
///
///  > Important:
/// This object is expected to be updated and restructured in the future, use with caution.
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
