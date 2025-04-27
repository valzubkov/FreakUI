//
//  ThemeManager.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 26.04.2025.
//

import SwiftUI

public enum ThemeStyle {
    case solid
    case smooth
}

public protocol ThemeProtocol {
    var style: ThemeStyle { get }
    var lightAccent: Color { get }
    var darkAccent: Color { get }
}

public final class ThemeManager {
    public static let shared = ThemeManager()
    
    public private(set) var currentTheme: ThemeProtocol?
    
    public var style: ThemeStyle {
        currentTheme?.style ?? .solid
    }
    
    private init() {}
    
    public func configure(with theme: ThemeProtocol) {
        self.currentTheme = theme
    }
}
