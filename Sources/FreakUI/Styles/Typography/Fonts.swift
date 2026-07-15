//
//  Fonts.swift
//  FreakUI
//

import SwiftUI

public extension Font {
    static func title3XS(weight: FreakFontWeight    = .semibold) -> Font { FreakFontResolver.textFont(pointSize: 13, weight: weight) }
    static func title2XS(weight: FreakFontWeight    = .semibold) -> Font { FreakFontResolver.textFont(pointSize: 14, weight: weight) }
    static func titleXS(weight: FreakFontWeight     = .semibold) -> Font { FreakFontResolver.textFont(pointSize: 15, weight: weight) }
    static func titleS(weight: FreakFontWeight      = .semibold) -> Font { FreakFontResolver.textFont(pointSize: 17, weight: weight) }
    static func titleM(weight: FreakFontWeight      = .semibold) -> Font { FreakFontResolver.textFont(pointSize: 18, weight: weight) }
    static func titleL(weight: FreakFontWeight      = .semibold) -> Font { FreakFontResolver.textFont(pointSize: 20, weight: weight) }
    static func titleXL(weight: FreakFontWeight     = .semibold) -> Font { FreakFontResolver.textFont(pointSize: 24, weight: weight) }
    static func title2XL(weight: FreakFontWeight    = .semibold) -> Font { FreakFontResolver.textFont(pointSize: 32, weight: weight) }
    static func title3XL(weight: FreakFontWeight    = .semibold) -> Font { FreakFontResolver.textFont(pointSize: 40, weight: weight) }
    static func title4XL(weight: FreakFontWeight    = .semibold) -> Font { FreakFontResolver.textFont(pointSize: 48, weight: weight) }

    static func subtitle3XS(weight: FreakFontWeight = .regular) -> Font { FreakFontResolver.textFont(pointSize: 8, weight: weight) }
    static func subtitle2XS(weight: FreakFontWeight = .regular) -> Font { FreakFontResolver.textFont(pointSize: 10, weight: weight) }
    static func subtitleXS(weight: FreakFontWeight  = .regular) -> Font { FreakFontResolver.textFont(pointSize: 11, weight: weight) }
    static func subtitleS(weight: FreakFontWeight   = .regular) -> Font { FreakFontResolver.textFont(pointSize: 12, weight: weight) }
    static func subtitleM(weight: FreakFontWeight   = .regular) -> Font { FreakFontResolver.textFont(pointSize: 15, weight: weight) }
    static func subtitleL(weight: FreakFontWeight   = .regular) -> Font { FreakFontResolver.textFont(pointSize: 17, weight: weight) }
    static func subtitleXL(weight: FreakFontWeight  = .regular) -> Font { FreakFontResolver.textFont(pointSize: 20, weight: weight) }
    static func subtitle2XL(weight: FreakFontWeight = .regular) -> Font { FreakFontResolver.textFont(pointSize: 24, weight: weight) }
    static func subtitle3XL(weight: FreakFontWeight = .regular) -> Font { FreakFontResolver.textFont(pointSize: 28, weight: weight) }
    static func subtitle4XL(weight: FreakFontWeight = .regular) -> Font { FreakFontResolver.textFont(pointSize: 32, weight: weight) }

    static func body3XS(weight: FreakFontWeight     = .regular) -> Font { FreakFontResolver.textFont(pointSize: 8, weight: weight) }
    static func body2XS(weight: FreakFontWeight     = .regular) -> Font { FreakFontResolver.textFont(pointSize: 10, weight: weight) }
    static func bodyXS(weight: FreakFontWeight      = .regular) -> Font { FreakFontResolver.textFont(pointSize: 11, weight: weight) }
    static func bodyS(weight: FreakFontWeight       = .regular) -> Font { FreakFontResolver.textFont(pointSize: 12, weight: weight) }
    static func bodyM(weight: FreakFontWeight       = .regular) -> Font { FreakFontResolver.textFont(pointSize: 14, weight: weight) }
    static func bodyL(weight: FreakFontWeight       = .regular) -> Font { FreakFontResolver.textFont(pointSize: 15, weight: weight) }
    static func bodyXL(weight: FreakFontWeight      = .regular) -> Font { FreakFontResolver.textFont(pointSize: 17, weight: weight) }
    static func body2XL(weight: FreakFontWeight     = .regular) -> Font { FreakFontResolver.textFont(pointSize: 20, weight: weight) }
    static func body3XL(weight: FreakFontWeight     = .regular) -> Font { FreakFontResolver.textFont(pointSize: 24, weight: weight) }
    static func body4XL(weight: FreakFontWeight     = .regular) -> Font { FreakFontResolver.textFont(pointSize: 28, weight: weight) }

    static func label3XS(weight: FreakFontWeight    = .regular) -> Font { FreakFontResolver.textFont(pointSize: 8, weight: weight) }
    static func label2XS(weight: FreakFontWeight    = .regular) -> Font { FreakFontResolver.textFont(pointSize: 9, weight: weight) }
    static func labelXS(weight: FreakFontWeight     = .regular) -> Font { FreakFontResolver.textFont(pointSize: 10, weight: weight) }
    static func labelS(weight: FreakFontWeight      = .regular) -> Font { FreakFontResolver.textFont(pointSize: 11, weight: weight) }
    static func labelM(weight: FreakFontWeight      = .regular) -> Font { FreakFontResolver.textFont(pointSize: 13, weight: weight) }
    static func labelL(weight: FreakFontWeight      = .regular) -> Font { FreakFontResolver.textFont(pointSize: 15, weight: weight) }
    static func labelXL(weight: FreakFontWeight     = .regular) -> Font { FreakFontResolver.textFont(pointSize: 17, weight: weight) }
    static func label2XL(weight: FreakFontWeight    = .regular) -> Font { FreakFontResolver.textFont(pointSize: 19, weight: weight) }
    static func label3XL(weight: FreakFontWeight    = .regular) -> Font { FreakFontResolver.textFont(pointSize: 22, weight: weight) }
    static func label4XL(weight: FreakFontWeight    = .regular) -> Font { FreakFontResolver.textFont(pointSize: 26, weight: weight) }

    static func caption3XS(weight: FreakFontWeight  = .semibold) -> Font { FreakFontResolver.textFont(pointSize: 8, weight: weight) }
    static func caption2XS(weight: FreakFontWeight  = .semibold) -> Font { FreakFontResolver.textFont(pointSize: 9, weight: weight) }
    static func captionXS(weight: FreakFontWeight   = .semibold) -> Font { FreakFontResolver.textFont(pointSize: 10, weight: weight) }
    static func captionS(weight: FreakFontWeight    = .semibold) -> Font { FreakFontResolver.textFont(pointSize: 11, weight: weight) }
    static func captionM(weight: FreakFontWeight    = .semibold) -> Font { FreakFontResolver.textFont(pointSize: 12, weight: weight) }
    static func captionL(weight: FreakFontWeight    = .semibold) -> Font { FreakFontResolver.textFont(pointSize: 14, weight: weight) }
    static func captionXL(weight: FreakFontWeight   = .semibold) -> Font { FreakFontResolver.textFont(pointSize: 16, weight: weight) }
    static func caption2XL(weight: FreakFontWeight  = .semibold) -> Font { FreakFontResolver.textFont(pointSize: 18, weight: weight) }
    static func caption3XL(weight: FreakFontWeight  = .semibold) -> Font { FreakFontResolver.textFont(pointSize: 20, weight: weight) }
    static func caption4XL(weight: FreakFontWeight  = .semibold) -> Font { FreakFontResolver.textFont(pointSize: 24, weight: weight) }

    static func number3XS(weight: FreakFontWeight   = .semibold) -> Font { FreakFontResolver.numberFont(pointSize: 10, weight: weight) }
    static func number2XS(weight: FreakFontWeight   = .semibold) -> Font { FreakFontResolver.numberFont(pointSize: 11, weight: weight) }
    static func numberXS(weight: FreakFontWeight    = .semibold) -> Font { FreakFontResolver.numberFont(pointSize: 12, weight: weight) }
    static func numberS(weight: FreakFontWeight     = .semibold) -> Font { FreakFontResolver.numberFont(pointSize: 14, weight: weight) }
    static func numberM(weight: FreakFontWeight     = .semibold) -> Font { FreakFontResolver.numberFont(pointSize: 16, weight: weight) }
    static func numberL(weight: FreakFontWeight     = .semibold) -> Font { FreakFontResolver.numberFont(pointSize: 20, weight: weight) }
    static func numberXL(weight: FreakFontWeight    = .semibold) -> Font { FreakFontResolver.numberFont(pointSize: 24, weight: weight) }
    static func number2XL(weight: FreakFontWeight   = .semibold) -> Font { FreakFontResolver.numberFont(pointSize: 28, weight: weight) }
    static func number3XL(weight: FreakFontWeight   = .semibold) -> Font { FreakFontResolver.numberFont(pointSize: 30, weight: weight) }
    static func number4XL(weight: FreakFontWeight   = .semibold) -> Font { FreakFontResolver.numberFont(pointSize: 32, weight: weight) }

    static func icon3XS(weight: FreakFontWeight     = .regular) -> Font { FreakFontResolver.iconFont(pointSize: 12, weight: weight) }
    static func icon2XS(weight: FreakFontWeight     = .regular) -> Font { FreakFontResolver.iconFont(pointSize: 14, weight: weight) }
    static func iconXS(weight: FreakFontWeight      = .regular) -> Font { FreakFontResolver.iconFont(pointSize: 16, weight: weight) }
    static func iconS(weight: FreakFontWeight       = .regular) -> Font { FreakFontResolver.iconFont(pointSize: 20, weight: weight) }
    static func iconM(weight: FreakFontWeight       = .regular) -> Font { FreakFontResolver.iconFont(pointSize: 24, weight: weight) }
    static func iconL(weight: FreakFontWeight       = .regular) -> Font { FreakFontResolver.iconFont(pointSize: 28, weight: weight) }
    static func iconXL(weight: FreakFontWeight      = .regular) -> Font { FreakFontResolver.iconFont(pointSize: 35, weight: weight) }
    static func icon2XL(weight: FreakFontWeight     = .regular) -> Font { FreakFontResolver.iconFont(pointSize: 40, weight: weight) }
    static func icon3XL(weight: FreakFontWeight     = .regular) -> Font { FreakFontResolver.iconFont(pointSize: 48, weight: weight) }
    static func icon4XL(weight: FreakFontWeight     = .regular) -> Font { FreakFontResolver.iconFont(pointSize: 64, weight: weight) }
}
