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
            .font(.numberM(weight: .semibold))
            .foregroundStyle(.primaryFont)
            .paddings(left: .paddingXS, right: .paddingXS, top: 0, bottom: 0)
            .background(.primaryBackground)
            .cornerRadius(.radius2XS)
    }
}

public struct WeightInsert: ViewModifier {
    public init() {}
    
    public func body(content: Content) -> some View {
        content
            .keyboardType(.decimalPad)
            .font(.numberM(weight: .semibold))
            .foregroundStyle(.primaryFont)
            .paddings(left: .paddingXS, right: .paddingXS, top: 0, bottom: 0)
            .background(.secondaryBackground)
            .cornerRadius(.radius2XS)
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

public struct TextInputStyle: ViewModifier {
    public init() {}
    
    public func body(content: Content) -> some View {
        content
            .textFieldStyle(.plain)
            .font(.bodyL(weight: .medium))
            .paddings(left: .paddingXS, right: .padding2XS, top: .paddingS, bottom: .paddingS)
            .background(.secondaryBackground)
            .cornerRadius(.radius4XS)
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
