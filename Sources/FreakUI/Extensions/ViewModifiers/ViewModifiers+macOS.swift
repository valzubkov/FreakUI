//
//  ViewModifiers+MacOS.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 30.11.2024.
//

import SwiftUI

#if os(macOS)

public struct RoundedCorners: Shape {
    public var radius: CGFloat
    public var corners: [Corners]

    public enum Corners : Sendable {
        case topLeft, topRight, bottomLeft, bottomRight, all
    }
    
    public init(
        radius: CGFloat,
        corners: [Corners]
    ) {
        self.radius = radius
        self.corners = corners
    }

    public func path(in rect: CGRect) -> Path {
        var path = Path()

        let w = rect.size.width
        let h = rect.size.height

        let isTopRightRounded = corners.contains(.topRight) || corners.contains(.all)
        let isTopLeftRounded = corners.contains(.topLeft) || corners.contains(.all)
        let isBottomRightRounded = corners.contains(.bottomRight) || corners.contains(.all)
        let isBottomLeftRounded = corners.contains(.bottomLeft) || corners.contains(.all)

        let tr = isTopRightRounded ? radius : 0
        let tl = isTopLeftRounded ? radius : 0
        let br = isBottomRightRounded ? radius : 0
        let bl = isBottomLeftRounded ? radius : 0

        path.move(to: CGPoint(x: w / 2.0, y: 0))
        path.addLine(to: CGPoint(x: w - tr, y: 0))
        path.addArc(center: CGPoint(x: w - tr, y: tr), radius: tr,
            startAngle: Angle(degrees: -90), endAngle: Angle(degrees: 0), clockwise: false)

        path.addLine(to: CGPoint(x: w, y: h - br))
        path.addArc(center: CGPoint(x: w - br, y: h - br), radius: br,
            startAngle: Angle(degrees: 0), endAngle: Angle(degrees: 90), clockwise: false)

        path.addLine(to: CGPoint(x: bl, y: h))
        path.addArc(center: CGPoint(x: bl, y: h - bl), radius: bl,
            startAngle: Angle(degrees: 90), endAngle: Angle(degrees: 180), clockwise: false)

        path.addLine(to: CGPoint(x: 0, y: tl))
        path.addArc(center: CGPoint(x: tl, y: tl), radius: tl,
            startAngle: Angle(degrees: 180), endAngle: Angle(degrees: 270), clockwise: false)

        path.closeSubpath()

        return path
    }
}

public struct TopLeftPlacement: ViewModifier {
    public init() {}
    
    public func body(content: Content) -> some View {
        content
            .frame(width: 500.0)
            .paddings(left: 24, right: 0, top: 24, bottom: 32)
    }
}

#endif
