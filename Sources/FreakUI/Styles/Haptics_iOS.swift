//
//  Haptics_iOS.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 24.10.2024.
//

import SwiftUI

#if os(iOS)

/// Singleton
///
/// Use this in the functions:
///
/// ```swift
///  HapticManager.shared.impact(style: .heavy)
///```
@MainActor
public class HapticManager {
    public static let shared = HapticManager()
    
    private init() {}
    
    public func impact(style: UIImpactFeedbackGenerator.FeedbackStyle) {
        let generator = UIImpactFeedbackGenerator(style: style)
        generator.impactOccurred()
    }
}

#endif
