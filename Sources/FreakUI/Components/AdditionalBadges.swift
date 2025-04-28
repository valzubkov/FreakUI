//
//  AdditionalBadges.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 16.03.2025.
//

import SwiftUI

public struct BigCheckmark: View {
    public init() {}
    
    public var body: some View {
        VStack {
            Image(systemName: "checkmark")
                .font(.iconXL)
                .foregroundStyle(.white)
        }
        .frame(width: 70, height: 70)
        .background(.primaryGreen)
        .cornerRadius(70)
    }
}

public struct BigXmark: View {
    public init() {}
    
    public var body: some View {
        VStack {
            Image(systemName: "xmark")
                .font(.iconXL)
                .foregroundStyle(.white)
        }
        .frame(width: 70, height: 70)
        .background(.primaryRed)
        .cornerRadius(70)
    }
}
