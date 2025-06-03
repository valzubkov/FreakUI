//
//  TiledBackground.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 03.06.2025.
//

import SwiftUI

/// Background, that accepts the texture
///
///  > Important:
/// This component is expected to be updated and restructured in the future, use with caution.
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
