//
//  Toasts.swift
//  FreakUI
//
//  Created with ❤️ by Valentine Zubkov on 18.01.2024 in Bali, Indonesia.
//

import SwiftUI

/// Singleton
///
/// Use this in the functions:
///
/// ```swift
///  ToastManager.shared.show("Success!")
///```
@MainActor
public class ToastManager: ObservableObject {
    public static let shared = ToastManager()
    
    @Published public private(set) var isDisplayed = false
    @Published public private(set) var message = ""
    @Published public private(set) var offsetX: CGFloat = -500
    
    public func show(_ message: String) {
        self.message = message
        
        withAnimation(.spring(response: 0.3)) {
            isDisplayed = true
            offsetX = 0
        }
        
        Task {
            try? await Task.sleep(for: .seconds(1.3))
            
            withAnimation(.spring(response: 0.7)) {
                offsetX = -500
            }
            
            try? await Task.sleep(for: .seconds(0.3))
            isDisplayed = false
            offsetX = -500
        }
    }
}

/// Overlays any view and shows the message
///
/// Wrap main view in ZStack, and add this view on top.
public struct ToastView: View {
    @ObservedObject private var toastManager = ToastManager.shared
    
    public init() {}

    public var body: some View {
        if toastManager.isDisplayed {
            HStack {
                VStack {
                    HStack(alignment: .center, spacing: 8) {
                        Image(systemName: "checkmark")
                            .font(.titleSM)
                            .foregroundStyle(.white)
                        
                        Text(toastManager.message)
                            .font(.bodyXL)
                            .foregroundStyle(.white)
                    }
                    .paddings(left: .paddingL, right: .paddingL, top: .paddingS, bottom: .paddingS)
                }
                .background(.primaryGreen)
                .cornerRadius(.radius2XS)
                .offset(x: toastManager.offsetX)
                
                Spacer()
            }
        }
    }
}
