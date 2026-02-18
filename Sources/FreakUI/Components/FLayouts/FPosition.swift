//
//  FPosition.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 16.02.2025.
//

import SwiftUI

public enum FPositionAlignment {
    case top
    case bottom
    case toast
}

/// Container for positioning content in the view
///
///  > Important:
/// This object is expected to be updated and restructured in the future, use with caution.
public struct FPosition<Content: View>: View {
    private let alignment: FPositionAlignment
    private let content: Content
    
    public init(
        alignment: FPositionAlignment,
        @ViewBuilder content: () -> Content
    ) {
        self.alignment = alignment
        self.content = content()
    }
    
    @ViewBuilder
    private var position: some View {
        switch alignment {
        case .top:
            VStack {
                HStack {
                    content
                }
                Spacer()
            }
        case .bottom:
            VStack {
                Spacer()
                HStack {
                    content
                }
                .paddings(left: 16, right: 16, top: 0, bottom: 100)
            }
            .ignoresSafeArea()
        case .toast:
            VStack {
                content
                    .paddings(left: 0, right: 0, top: 180, bottom: 0)
                Spacer()
            }
        }
    }
    
    public var body: some View {
        position
    }
}
