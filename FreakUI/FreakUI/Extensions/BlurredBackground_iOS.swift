//
//  BlurredBackground_iOS.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 14.02.2025.
//

import SwiftUI

#if os(iOS)

public struct BlurredBackground: ViewModifier {
    @Environment(\.colorScheme) private var colorScheme
    
    public init() {}
    
    private var style: UIBlurEffect.Style {
        switch colorScheme {
        case .light:
            return .systemThinMaterial
        case .dark:
            return .systemUltraThinMaterial
        @unknown default:
            return .systemThinMaterial
        }
    }
    
    public func body(content: Content) -> some View {
        content.background(
            UIViewRepresentableBlur(style: style)
        )
    }
}

private struct UIViewRepresentableBlur: UIViewRepresentable {
    let style: UIBlurEffect.Style
    
    func makeUIView(context: Context) -> UIVisualEffectView {
        UIVisualEffectView(effect: UIBlurEffect(style: style))
    }
    
    func updateUIView(_ uiView: UIVisualEffectView, context: Context) {
        uiView.effect = UIBlurEffect(style: style)
    }
}

public extension View {
    func blurredBackground() -> some View {
        modifier(BlurredBackground())
    }
}

#endif
