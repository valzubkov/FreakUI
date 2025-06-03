//
//  ViewExtension.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 20.10.2024.
//

import SwiftUI

extension View {
    public func asButton(action: @escaping () -> Void) -> some View {
        Button {
            action()
        } label: {
            self
        }
        .buttonStyle(PlainButtonStyle())
    }
    
    public func asAppleAvatar() -> some View {
        modifier(AsAppleAvatar())
    }
    
    public func topButtonPosition() -> some View {
        modifier(TopButtonsPosition())
    }
    
    public func horizontalScrollEffect() -> some View {
        modifier(HorizontalScrollEffect())
    }
    
    public func singleLineLimit() -> some View {
        modifier(SingleLineLimit())
    }
    
    public func onFirstAppear(perform: (() -> Void)?) -> some View {
        modifier(OnFirstAppearViewModifier(perform: perform))
    }
    
    public func basicToggle() -> some View {
        modifier(ToggleModifier())
    }
    
    public func paddings(
        left: CGFloat,
        right: CGFloat,
        top: CGFloat,
        bottom: CGFloat
    ) -> some View {
        modifier(Paddings(
            left: left,
            right: right,
            top: top,
            bottom: bottom
        ))
    }
}
