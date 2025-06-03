//
//  Counters.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 09.02.2025.
//

import SwiftUI

public struct StepCounter: View {
    private let step: Int
    
    public init(
        step: Int
    ) {
        self.step = step
    }
    
    public var body: some View {
        ZStack {
            Ellipse()
                .frame(width: 40, height: 40)
                .foregroundStyle(.secondaryBackground)
            Text("\(step)")
                .foregroundStyle(.primaryAccent)
                .font(.titleLG)
        }
    }
}

public struct AmountCounter: View {
    private let amount: Int
    private let backgroundColor: Color
    private let cornerRadius: CGFloat
    
    public init(
        amount: Int,
        backgroundColor: Color,
        cornerRadius: CGFloat
    ) {
        self.amount = amount
        self.backgroundColor = backgroundColor
        self.cornerRadius = cornerRadius
    }
    
    public var body: some View {
        HStack {
            Text("\(amount)")
                .font(.numberSM)
                .paddings(left: 8, right: 8, top: 2, bottom: 2)
        }
        .cornerRadius(cornerRadius)
        .background(backgroundColor)
    }
}
