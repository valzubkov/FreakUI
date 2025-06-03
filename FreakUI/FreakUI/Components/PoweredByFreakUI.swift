//
//  PoweredByFreakUI.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 16.05.2025.
//

import SwiftUI

/// Appreciate if tou will add this to your app!
///
///  > Important:
/// This object is expected to be updated and restructured in the future, use with caution.
public struct PoweredByFreakUI: View {
    private var freakUIURL: URL {
        URL(string: "https://freakui.com")!
    }
    
    @ViewBuilder
    private var poweredByFreakUI: some View {
        HStack(alignment: .firstTextBaseline, spacing: 8) {
            Text("Powered by")
            
            Link(destination: freakUIURL) {
                HStack(alignment: .center, spacing: 8) {
                    Text("FreakUI")
                        .font(.system(size: 12, weight: .semibold, design: .monospaced))
                        .foregroundStyle(.black)
                        .paddings(left: 6, right: 6, top: 2, bottom: 2)
                }
                .background(.white)
                .cornerRadius(3)
            }
        }
        .font(.bodySM)
        .foregroundStyle(.white.opacity(0.5))
    }
    
    public init() {}
    
    public var body: some View {
        poweredByFreakUI
    }
}
