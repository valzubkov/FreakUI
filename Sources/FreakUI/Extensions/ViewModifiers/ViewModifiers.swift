//
//  ViewModifiers.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 13.07.2024.
//

import SwiftUI

public struct AsAppleAvatar: ViewModifier {
    public init() {}
    
    public func body(content: Content) -> some View {
        content
            .font(.title4XL(weight: .semibold))
            .foregroundColor(.white.opacity(0.9))
            .frame(width: 120, height: 120)
            .background(.gray.opacity(0.5))
            .cornerRadius(120)
    }
}

public struct TopButtonsPosition: ViewModifier {
    public init() {}
    
    public func body(content: Content) -> some View {
        content
            .padding(.top, 24)
            .padding(.bottom, 16)
            .padding(.horizontal)
    }
}

public struct HorizontalScrollEffect: ViewModifier {
    public init() {}
    
    public func body(content: Content) -> some View {
        content
            .containerRelativeFrame(.horizontal, count: 1, spacing: 8)
            .scrollTransition { content, phase in
                content
                    .scaleEffect(x: phase.isIdentity ? 1.0 : 1.0,
                                 y: phase.isIdentity ? 1.0 : 0.9)
            }
    }
}

public struct SingleLineLimit: ViewModifier {
    public init() {}
    
    public func body(content: Content) -> some View {
        content
            .lineLimit(1)
            .truncationMode(.tail)
    }
}

public struct OnFirstAppearViewModifier: ViewModifier {
    @State private var didAppear: Bool = false
    let perform: (() -> Void)?
    
    public init(
        perform: (() -> Void)? = nil
    ) {
        self.perform = perform
    }
    
    public func body(content: Content) -> some View {
        content
            .onAppear {
                if !didAppear {
                    perform?()
                    didAppear = true
                }
            }
    }
}

public struct ToggleModifier: ViewModifier {
    public init() {}
    
    public func body(content: Content) -> some View {
        content
            .foregroundColor(.secondaryFont)
            .font(.bodyM(weight: .regular))
            .labelsHidden()
            .toggleStyle(SwitchToggleStyle(tint: .primaryAccent))
    }
}

public struct Paddings: ViewModifier {
    let left: CGFloat
    let right: CGFloat
    let top: CGFloat
    let bottom: CGFloat
    
    public init(
        left: CGFloat,
        right: CGFloat,
        top: CGFloat,
        bottom: CGFloat
    ) {
        self.left = left
        self.right = right
        self.top = top
        self.bottom = bottom
    }
    
    public func body(content: Content) -> some View {
        content
            .padding(.leading, left)
            .padding(.trailing, right)
            .padding(.top, top)
            .padding(.bottom, bottom)
    }
}
