//
//  ViewExtension+macOS.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 01.12.2024.
//

import SwiftUI

#if os(macOS)

extension View {
    public func cornerRadius(_ radius: CGFloat, corners: [RoundedCorners.Corners]) -> some View {
        clipShape(RoundedCorners(radius: radius, corners: corners))
    }
    
    public func topLeftPlacement() -> some View {
        modifier(TopLeftPlacement())
    }
}

#endif
