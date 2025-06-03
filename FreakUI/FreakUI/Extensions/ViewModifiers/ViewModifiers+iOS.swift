//
//  ViewModifiers+iOS.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 30.11.2024.
//

import SwiftUI

#if os(iOS)

public struct DurationInsert: ViewModifier {
    public init() {}
    
    public func body(content: Content) -> some View {
        content
            .keyboardType(.decimalPad)
            .foregroundStyle(.primaryFont)
            .paddings(left: 10, right: 10, top: 12, bottom: 12)
            .background(.secondaryBackground)
            .cornerRadius(8)
    }
}

public struct WeightInsert: ViewModifier {
    public init() {}
    
    public func body(content: Content) -> some View {
        content
            .keyboardType(.decimalPad)
            .font(.system(size: 19, weight: .regular))
            .paddings(left: 16, right: 16, top: 0, bottom: 0)
            .frame(height: 50.0)
            .background(.gray.opacity(0.1))
            .cornerRadius(10)
    }
}

public struct InputFrame: ViewModifier {
    public init() {}
    
    public func body(content: Content) -> some View {
        content
            .background(.secondaryBackground)
            .cornerRadius(8, corners: .allCorners)
//            .overlay(
//                RoundedRectangle(cornerRadius: 8)
//                    .stroke(style: StrokeStyle(lineWidth: 1))
//                    .foregroundStyle(.primaryAccentBackground)
//            )
    }
}

struct NewRecordPickerStyles: ViewModifier {
    public init() {}
    
    func body(content: Content) -> some View {
        content
            .labelsHidden()
            .textFieldStyle(.plain)
            .pickerStyle(.menu)
            .datePickerStyle(.wheel)
    }
}

public struct CornerStyle: Shape {
    public var cornerRadius: CGFloat
    public var corners: UIRectCorner
    
    public init(
        cornerRadius: CGFloat,
        corners: UIRectCorner
    ) {
        self.cornerRadius = cornerRadius
        self.corners = corners
    }

    public func path(in rect: CGRect) -> Path {
        let path = UIBezierPath(roundedRect: rect, byRoundingCorners: corners, cornerRadii: CGSize(width: cornerRadius, height: cornerRadius))
        return Path(path.cgPath)
    }
}

public struct WheelPickerHeight: ViewModifier {
    public let isWide: Bool
    
    public init(
        isWide: Bool
    ) {
        self.isWide = isWide
    }
    
    public func body(content: Content) -> some View {
        content
            .frame(height: isWide ? 200 : 100)
            .pickerStyle(.wheel)
    }
}

#endif
