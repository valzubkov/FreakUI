//
//  Strokes.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 16.02.2025.
//

import SwiftUI

public enum StrokeSide: Sendable {
    case top
    case left
    case right
    case bottom
    case all
}

/// For not-rounded corners
///
///  > Important:
/// This object is expected to be updated and restructured in the future, use with caution.
public struct SideStrokeShape: Shape {
    private let cornerRadius: CGFloat
    private let strokeSides: [StrokeSide]
    private let lineWidth: CGFloat
    
    public init(
        cornerRadius: CGFloat,
        strokeSides: [StrokeSide],
        lineWidth: CGFloat
    ) {
        self.cornerRadius = cornerRadius
        self.strokeSides = strokeSides
        self.lineWidth = lineWidth
    }
    
    public func path(in rect: CGRect) -> Path {
        var path = Path()
        
        let adjustedRect = rect.insetBy(dx: lineWidth / 2, dy: lineWidth / 2)
        
        if strokeSides.contains(.all) || strokeSides.contains(.top) {
            path.move(to: CGPoint(x: adjustedRect.minX + cornerRadius, y: adjustedRect.minY))
            path.addLine(to: CGPoint(x: adjustedRect.maxX - cornerRadius, y: adjustedRect.minY))
        }
        
        if strokeSides.contains(.all) || strokeSides.contains(.bottom) {
            path.move(to: CGPoint(x: adjustedRect.minX + cornerRadius, y: adjustedRect.maxY))
            path.addLine(to: CGPoint(x: adjustedRect.maxX - cornerRadius, y: adjustedRect.maxY))
        }
        
        if strokeSides.contains(.all) || strokeSides.contains(.left) {
            path.move(to: CGPoint(x: adjustedRect.minX, y: adjustedRect.minY + cornerRadius))
            path.addLine(to: CGPoint(x: adjustedRect.minX, y: adjustedRect.maxY - cornerRadius))
        }
        
        if strokeSides.contains(.all) || strokeSides.contains(.right) {
            path.move(to: CGPoint(x: adjustedRect.maxX, y: adjustedRect.minY + cornerRadius))
            path.addLine(to: CGPoint(x: adjustedRect.maxX, y: adjustedRect.maxY - cornerRadius))
        }
        
        return path
    }
}

/// For rounded corners
///
///  > Important:
/// This object is expected to be updated and restructured in the future, use with caution.
public struct SideStrokeShapeNew: Shape {
    private let cornerRadius: CGFloat
    private let strokeSides: [StrokeSide]
    private let lineWidth: CGFloat
    
    public init(
        cornerRadius: CGFloat,
        strokeSides: [StrokeSide],
        lineWidth: CGFloat
    ) {
        self.cornerRadius = cornerRadius
        self.strokeSides = strokeSides
        self.lineWidth = lineWidth
    }
    
    public func path(in rect: CGRect) -> Path {
        var path = Path()
        
        let adjustedRect = rect.insetBy(dx: lineWidth / 2, dy: lineWidth / 2)
        
        // Always draw arcs for corners
        if cornerRadius > 0 {
            // Top-left corner
            path.move(to: CGPoint(x: adjustedRect.minX, y: adjustedRect.minY + cornerRadius))
            path.addArc(
                center: CGPoint(x: adjustedRect.minX + cornerRadius, y: adjustedRect.minY + cornerRadius),
                radius: cornerRadius,
                startAngle: .degrees(180),
                endAngle: .degrees(270),
                clockwise: false
            )
            
            // Top-right corner
            path.move(to: CGPoint(x: adjustedRect.maxX - cornerRadius, y: adjustedRect.minY))
            path.addArc(
                center: CGPoint(x: adjustedRect.maxX - cornerRadius, y: adjustedRect.minY + cornerRadius),
                radius: cornerRadius,
                startAngle: .degrees(270),
                endAngle: .degrees(0),
                clockwise: false
            )
            
            // Bottom-right corner
            path.move(to: CGPoint(x: adjustedRect.maxX, y: adjustedRect.maxY - cornerRadius))
            path.addArc(
                center: CGPoint(x: adjustedRect.maxX - cornerRadius, y: adjustedRect.maxY - cornerRadius),
                radius: cornerRadius,
                startAngle: .degrees(0),
                endAngle: .degrees(90),
                clockwise: false
            )
            
            // Bottom-left corner
            path.move(to: CGPoint(x: adjustedRect.minX + cornerRadius, y: adjustedRect.maxY))
            path.addArc(
                center: CGPoint(x: adjustedRect.minX + cornerRadius, y: adjustedRect.maxY - cornerRadius),
                radius: cornerRadius,
                startAngle: .degrees(90),
                endAngle: .degrees(180),
                clockwise: false
            )
        }
        
        // Add lines for specified sides
        if strokeSides.contains(.all) || strokeSides.contains(.top) {
            path.move(to: CGPoint(x: adjustedRect.minX + cornerRadius, y: adjustedRect.minY))
            path.addLine(to: CGPoint(x: adjustedRect.maxX - cornerRadius, y: adjustedRect.minY))
        }
        
        if strokeSides.contains(.all) || strokeSides.contains(.right) {
            path.move(to: CGPoint(x: adjustedRect.maxX, y: adjustedRect.minY + cornerRadius))
            path.addLine(to: CGPoint(x: adjustedRect.maxX, y: adjustedRect.maxY - cornerRadius))
        }
        
        if strokeSides.contains(.all) || strokeSides.contains(.bottom) {
            path.move(to: CGPoint(x: adjustedRect.maxX - cornerRadius, y: adjustedRect.maxY))
            path.addLine(to: CGPoint(x: adjustedRect.minX + cornerRadius, y: adjustedRect.maxY))
        }
        
        if strokeSides.contains(.all) || strokeSides.contains(.left) {
            path.move(to: CGPoint(x: adjustedRect.minX, y: adjustedRect.maxY - cornerRadius))
            path.addLine(to: CGPoint(x: adjustedRect.minX, y: adjustedRect.minY + cornerRadius))
        }
        
        return path
    }
}
