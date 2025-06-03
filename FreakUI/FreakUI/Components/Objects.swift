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

public struct TiledBackground: View {
    private let image: Image
    private let tileSize: CGFloat
    
    public init(
        image: Image,
        tileSize: CGFloat
    ) {
        self.image = image
        self.tileSize = tileSize
    }

    public var body: some View {
        GeometryReader { geometry in
            let columns = Int(geometry.size.width / tileSize) + 2
            let rows = Int(geometry.size.height / tileSize) + 2

            ForEach(0..<rows, id: \.self) { row in
                ForEach(0..<columns, id: \.self) { col in
                    image
                        .resizable()
                        .frame(width: tileSize, height: tileSize)
                        .position(
                            x: CGFloat(col) * tileSize + tileSize / 2,
                            y: CGFloat(row) * tileSize + tileSize / 2
                        )
                }
            }
        }
        .ignoresSafeArea()
    }
}
