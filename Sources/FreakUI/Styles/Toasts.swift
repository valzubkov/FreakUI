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
                            .font(.system(size: 14, weight: .black, design: .rounded))
                            .foregroundStyle(.primaryFont)
                        
                        Text(toastManager.message)
                            .font(.system(size: 16, weight: .semibold, design: .rounded))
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
                            .font(.system(size: 14, weight: .black, design: .rounded))
                            .foregroundStyle(.primaryInvertedFont)
                        
                        Text(toastManager.message)
                            .font(.system(size: 16, weight: .semibold, design: .rounded))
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

//struct Toast_Previews: PreviewProvider {
//    static var previews: some View {
//        PreviewToast()
//    }
//}
//
//private struct PreviewToast: View {
//    var body: some View {
//        FPreviewWrapper(title: "Toast") {
//            ZStack {
//                // Background
//                Color.primaryBackground
//                    .ignoresSafeArea()
//                
//                // Demo content
//                VStack(spacing: 20) {
//                    Text("Main Content")
//                    
//                    // Multiple test buttons
//                    VStack(spacing: 12) {
//                        Button("Show Short Toast") {
//                            ToastManager.shared.show("Success!")
//                        }
//                        
//                        Button("Show Long Toast") {
//                            ToastManager.shared.show("This is a longer message that demonstrates how the toast handles multiple lines of text")
//                        }
//                    }
//                }
//                
//                // Toast
//                VStack {
//                    ToastView()
////                        .padding(.horizontal)
//                    Spacer()
//                }
//            }
//        }
//    }
//}
