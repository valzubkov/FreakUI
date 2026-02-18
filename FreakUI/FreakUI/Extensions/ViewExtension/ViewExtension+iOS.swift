//
//  ViewExtension+iOS.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 01.12.2024.
//

import SwiftUI

#if os(iOS)

extension View {
    public func durationInsert() -> some View {
        modifier(DurationInsert())
    }
    
    public func weightInsert() -> some View {
        modifier(WeightInsert())
    }
    
    public func inputFrame() -> some View {
        modifier(InputFrame())
    }
    
    public func textInputStyle() -> some View {
        modifier(TextInputStyle())
    }
    
    public func newRecordPickerStyles() -> some View {
        modifier(NewRecordPickerStyles())
    }
    
    public func cornerRadius(_ radius: CGFloat, corners: UIRectCorner) -> some View {
        clipShape(CornerStyle(cornerRadius: radius, corners: corners))
    }
    
    public func wheelPickerHeight(isWide: Bool) -> some View {
        modifier(WheelPickerHeight(isWide: isWide))
    }
}

#endif
