//
//  Counters.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 09.02.2025.
//

import SwiftUI

/// Counter of the amount of steps
///
///  > Warning:
/// This object is expected to be deprecated in the future, use with caution. Migration instructions will be provided in the release notes.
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
                .font(.titleL(weight: .bold))
        }
    }
}

/// Counter of the amount
///
///  > Warning:
/// This object is expected to be deprecated in the future, use with caution. Migration instructions will be provided in the release notes.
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
                .font(.numberS(weight: .semibold))
                .paddings(left: 8, right: 8, top: 2, bottom: 2)
        }
        .cornerRadius(cornerRadius)
        .background(backgroundColor)
    }
}
