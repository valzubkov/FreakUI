//
//  Toasts.swift
//  FreakUI
//
//  Created with ❤️ by Valentine Zubkov on 18.01.2024 in Bali, Indonesia.
//

import SwiftUI
import Combine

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
    @Published public private(set) var icon: String? = nil
    @Published public private(set) var offsetX: CGFloat = -500
    
    public func show(_ message: String, icon: String? = nil) {
        self.message = message
        self.icon = icon
        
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
            self.icon = nil
        }
    }
}

/// Overlays any view and shows the message
///
/// Wrap main view in ZStack, and add this view on top.
///
///  > Important:
/// This object is expected to be updated and restructured in the future, use with caution.
public struct ToastView: View {
    @ObservedObject private var toastManager = ToastManager.shared
    
    public init() {}
    
#if os(iOS)
    
    public var body: some View {
        if toastManager.isDisplayed {
            HStack {
                VStack {
                    HStack(alignment: .center, spacing: 8) {
                        Image(systemName: toastManager.icon ?? "checkmark")
                            .font(FreakFontResolver.systemIconFont(pointSize: 14, weight: .black, systemDesign: .rounded))
                            .foregroundStyle(.primaryFont)
                        
                        Text(toastManager.message)
                            .font(FreakFontResolver.textFont(pointSize: 16, weight: .semibold, systemDesign: .rounded))
                            .foregroundStyle(.primaryFont)
                    }
                    .paddings(left: .paddingS, right: .paddingL, top: .padding2XS, bottom: .padding2XS)
                }
                .background(
                    Color.clear
                        .blurredBackground()
                )
                .cornerRadius(.radius4XS)
                .offset(x: toastManager.offsetX)
                
                Spacer()
            }
        }
    }
    
#elseif os(macOS)

    public var body: some View {
        if toastManager.isDisplayed {
            HStack {
                VStack {
                    HStack(alignment: .center, spacing: 8) {
                        Image(systemName: toastManager.icon ?? "checkmark")
                            .font(FreakFontResolver.systemIconFont(pointSize: 14, weight: .black, systemDesign: .rounded))
                            .foregroundStyle(.primaryInvertedFont)
                        
                        Text(toastManager.message)
                            .font(FreakFontResolver.textFont(pointSize: 16, weight: .semibold, systemDesign: .rounded))
                            .foregroundStyle(.primaryInvertedFont)
                    }
                    .paddings(left: .paddingS, right: .paddingL, top: .padding2XS, bottom: .padding2XS)
                }
                .background(.primaryAccent)
                .cornerRadius(.radius4XS)
                .offset(x: toastManager.offsetX)
                
                Spacer()
            }
        }
    }
    
#endif

    
}
