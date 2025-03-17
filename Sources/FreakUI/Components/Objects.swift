//
//  Objects.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 24.12.2024.
//

import SwiftUI

public enum DiagonalPosition: Sendable {
    case right
    case left
}

public struct DiagonalRectangle: Shape {
    private let position: DiagonalPosition
    private let diagonalPercentage: CGFloat
    
    public init(
        position: DiagonalPosition,
        diagonalPercentage: CGFloat
    ) {
        self.position = position
        self.diagonalPercentage = diagonalPercentage
    }

    public func path(in rect: CGRect) -> Path {
        let diagonalOffset = rect.width * diagonalPercentage
        var path = Path()

        switch position {
        case .right:
            path.move(to: CGPoint(x: rect.minX, y: rect.minY))
            path.addLine(to: CGPoint(x: rect.maxX - diagonalOffset, y: rect.minY))
            path.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY))
            path.addLine(to: CGPoint(x: rect.minX, y: rect.maxY))
           
        case .left:
            path.move(to: CGPoint(x: rect.minX, y: rect.minY))
            path.addLine(to: CGPoint(x: rect.maxX, y: rect.minY))
            path.addLine(to: CGPoint(x: rect.maxX - diagonalOffset, y: rect.maxY))
            path.addLine(to: CGPoint(x: rect.minX, y: rect.maxY))
        }

        path.closeSubpath()
        return path
    }
}

public struct DiagonalLine: Shape {
    private let position: DiagonalPosition
    private let diagonalPercentage: CGFloat
    
    public init(
        position: DiagonalPosition,
        diagonalPercentage: CGFloat
    ) {
        self.position = position
        self.diagonalPercentage = diagonalPercentage
    }

    public func path(in rect: CGRect) -> Path {
        var path = Path()

        switch position {
        case .right:
            path.move(to: CGPoint(x: rect.minX, y: rect.minY))
            path.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY * diagonalPercentage))
        case .left:
            path.move(to: CGPoint(x: rect.minX, y: rect.maxY * diagonalPercentage))
            path.addLine(to: CGPoint(x: rect.maxX, y: rect.minY))
        }

        return path
    }
}
