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
//            ConsistentPosition(alignment: .toast) {
                ZStack {
                    RoundedRectangle(cornerRadius: 16)
                        .frame(width: 240.0, height: 200.0)
                        .foregroundStyle(.black.opacity(0))

                    VStack(alignment: .center, spacing: 16) {
                        Image(systemName: "checkmark")
                            .font(.iconXXL)
                            .foregroundStyle(.primaryAccent)

                        Text(toastManager.message)
                            .font(.titleMD)
                            .foregroundStyle(.primaryFont)
                    }
                }
                .clipShape(RoundedRectangle(cornerRadius: 16))
//            }
        }
    }
}
