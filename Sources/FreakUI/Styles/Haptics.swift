//
//  Haptics.swift
//  FreakUI
//

import SwiftUI

#if os(iOS)
import UIKit
#elseif os(macOS)
import AppKit
#endif

/// The impact strength requested by a FreakUI interaction.
public enum FHapticImpact: CaseIterable, Sendable {
    case soft
    case light
    case medium
    case rigid
    case heavy
}

/// Plays FreakUI haptics for components and client-owned interactions.
@MainActor
public final class FHapticManager {
    /// Shared haptic service used by FreakUI and optional client calls.
    public static let shared = FHapticManager()

    private init() {}

    /// Plays the closest platform feedback for the requested impact.
    public func play(_ impact: FHapticImpact) {
        #if os(iOS)
        let generator = UIImpactFeedbackGenerator(style: impact.uiKitStyle)
        generator.prepare()
        generator.impactOccurred()
        #elseif os(macOS)
        NSHapticFeedbackManager.defaultPerformer.perform(
            impact.appKitPattern,
            performanceTime: .now
        )
        #endif
    }
}

#if os(iOS)
private extension FHapticImpact {
    var uiKitStyle: UIImpactFeedbackGenerator.FeedbackStyle {
        switch self {
        case .soft: .soft
        case .light: .light
        case .medium: .medium
        case .rigid: .rigid
        case .heavy: .heavy
        }
    }
}
#elseif os(macOS)
private extension FHapticImpact {
    var appKitPattern: NSHapticFeedbackManager.FeedbackPattern {
        switch self {
        case .soft, .light: .alignment
        case .medium: .levelChange
        case .rigid, .heavy: .generic
        }
    }
}
#endif
