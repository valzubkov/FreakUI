//
//  ThemeManager.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 26.04.2025.
//

import SwiftUI

public enum SpacingScale {
    case small
    case medium
    case large
}

public enum RadiusScale {
    case small
    case medium
    case large
}

public protocol ThemeProtocol {
    var lightAccent: Color { get }
    var darkAccent: Color { get }
    var spacingScale: SpacingScale { get }
    var radiusScale: RadiusScale { get }
}

public final class ThemeManager {
    public static let shared = ThemeManager()
    
    public private(set) var currentTheme: ThemeProtocol?
    
    public var spacingScale: SpacingScale {
        currentTheme?.spacingScale ?? .medium
    }
    
    public var radiusScale: RadiusScale {
        currentTheme?.radiusScale ?? .medium
    }
    
    private init() {}
    
    public func configure(with theme: ThemeProtocol) {
        self.currentTheme = theme
    }
}
