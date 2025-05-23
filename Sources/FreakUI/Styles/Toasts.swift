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
    
    public func show(_ message: String) {
        self.message = message
        withAnimation {
            isDisplayed = true
        }
        
        Task {
            try? await Task.sleep(for: .seconds(1.5))
            withAnimation {
                isDisplayed = false
            }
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
            FPosition(alignment: .top) {
                VStack {
                    HStack(alignment: .center, spacing: 8) {
                        Image(systemName: "checkmark")
                            .font(.titleSM)
                            .foregroundStyle(.white)
                        
                        Text(toastManager.message)
                            .font(.bodyXL)
                            .foregroundStyle(.white)
                        Spacer()
                    }
                    .paddings(left: .paddingL, right: 0, top: .paddingS, bottom: .paddingS)
                }
                .background(.primaryGreen.opacity(0.8))
                .cornerRadius(.radius2XS)
            }
        }
    }
}
