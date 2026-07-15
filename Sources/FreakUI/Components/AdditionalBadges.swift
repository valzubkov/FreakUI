//
//  AdditionalBadges.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 16.03.2025.
//

import SwiftUI

/// Big checkmark
///
///  > Warning:
/// This object is expected to be deprecated in the future, use with caution. Migration instructions will be provided in the release notes.
public struct BigCheckmark: View {
    public init() {}
    
    public var body: some View {
        VStack {
            Image(systemName: "checkmark")
                .font(.iconXL(weight: .regular))
                .foregroundStyle(.white)
        }
        .frame(width: 70, height: 70)
        .background(.primaryGreen)
        .cornerRadius(70)
    }
}

/// Big x-mark
///
///  > Warning:
/// This object is expected to be deprecated in the future, use with caution. Migration instructions will be provided in the release notes.
public struct BigXmark: View {
    public init() {}
    
    public var body: some View {
        VStack {
            Image(systemName: "xmark")
                .font(.iconXL(weight: .regular))
                .foregroundStyle(.white)
        }
        .frame(width: 70, height: 70)
        .background(.primaryRed)
        .cornerRadius(70)
    }
}
