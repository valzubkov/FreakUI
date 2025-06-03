//
//  EmptyViews_macOS.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 09.12.2024.
//

import SwiftUI

#if os(macOS)

/// Deprecated, use ``FEmptyView`` instead
public struct DefaultEmptyView: View {
    private let title: String
    private let subtitle: String
    private let icon: String
    
    public init(
        title: String,
        subtitle: String,
        icon: String
    ) {
        self.title = title
        self.subtitle = subtitle
        self.icon = icon
    }

    public var body: some View {
        VStack {
            ContentUnavailableView {
                VStack(spacing: 16) {
                    Image(systemName: icon)
                        .font(.system(size: 48, weight: .regular))
                        .foregroundColor(.secondary)
                    Text(title)
                }
            } description: {
                Text(subtitle)
            }
        }
    }
}

/// Deprecated, use ``FEmptyView`` instead
public struct DefaultEmptyViewWithAction: View {
    private let title: String
    private let subtitle: String
    private let icon: String
    private let buttonText: String
    private let action: () -> Void
    
    public init(
        title: String,
        subtitle: String,
        icon: String,
        buttonText: String,
        action: @escaping () -> Void
    ) {
        self.title = title
        self.subtitle = subtitle
        self.icon = icon
        self.buttonText = buttonText
        self.action = action
    }

    public var body: some View {
        VStack {
            ContentUnavailableView {
                VStack(spacing: 16) {
                    Image(systemName: icon)
                        .font(.system(size: 48, weight: .regular))
                        .foregroundColor(.secondary)
                    Text(title)
                }
            } description: {
                Text(subtitle)
            } actions: {
                FButton(
                    style: .primary,
                    size: .large,
                    sizingMode: .hugContents,
                    title: buttonText,
                    paddings: 56
                ) {
                    action()
                }
            }
        }
    }
}

#endif
