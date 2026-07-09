//
//  Fonts.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 29.09.2024.
//

import Foundation
import SwiftUI

extension Font {
    public static let titleXXL = Font.system(size: 48, weight: .semibold, design: .rounded)
    public static let titleXL = Font.system(size: 24, weight: .bold, design: .default)
    public static let titleLG = Font.system(size: 20, weight: .bold, design: .default)
    public static let titleMD = Font.system(size: 18, weight: .semibold, design: .default)
    public static let titleSM = Font.system(size: 17, weight: .semibold, design: .default)
    public static let titleXS = Font.system(size: 15, weight: .bold, design: .default)
    
    public static let subtitleLG = Font.system(size: 17, weight: .semibold, design: .default)
    public static let subtitleMD = Font.system(size: 15, weight: .medium, design: .default)
    public static let subtitleSM = Font.system(size: 12, weight: .regular, design: .default)
    
    public static let numberXXL = Font.system(size: 32, weight: .semibold, design: .monospaced)
    public static let numberXL = Font.system(size: 28, weight: .semibold, design: .monospaced)
    public static let numberLG = Font.system(size: 24, weight: .semibold, design: .monospaced)
    public static let numberMD = Font.system(size: 16, weight: .semibold, design: .monospaced)
    public static let numberSM = Font.system(size: 14, weight: .semibold, design: .monospaced)
    public static let numberXS = Font.system(size: 12, weight: .bold, design: .monospaced)
    public static let numberXXS = Font.system(size: 10, weight: .semibold, design: .monospaced)
    
    public static let captionXL = Font.system(size: 16, weight: .semibold, design: .default)
    public static let captionLG = Font.system(size: 14, weight: .semibold, design: .default)
    public static let captionMD = Font.system(size: 12, weight: .semibold, design: .default)
    public static let captionSM = Font.system(size: 10, weight: .semibold, design: .default)
    
    public static let labelLG = Font.system(size: 15, weight: .medium, design: .default)
    public static let labelMD = Font.system(size: 13, weight: .regular, design: .default)
    public static let labelSM = Font.system(size: 11, weight: .regular, design: .default)
    
    public static let bodyXXL = Font.system(size: 17, weight: .regular, design: .default)
    public static let bodyXL = Font.system(size: 15, weight: .medium, design: .default)
    public static let bodyLG = Font.system(size: 14, weight: .medium, design: .default)
    public static let bodyMD = Font.system(size: 14, weight: .regular, design: .default)
    public static let bodySM = Font.system(size: 12, weight: .regular, design: .default)
    
    public static let iconXXL = Font.system(size: 64, weight: .semibold, design: .default)
    public static let iconXL = Font.system(size: 35, weight: .regular, design: .default)
}
