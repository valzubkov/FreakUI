//
//  Fonts.swift
//  FreakUI
//

import SwiftUI

@MainActor
public extension Font {
    /// 13-point title token.
    static func title3XS(weight: FFontWeight    = .semibold) -> Font { FFontResolver.textFont(pointSize: 13, weight: weight) }
    /// 14-point title token.
    static func title2XS(weight: FFontWeight    = .semibold) -> Font { FFontResolver.textFont(pointSize: 14, weight: weight) }
    /// 15-point title token.
    static func titleXS(weight: FFontWeight     = .semibold) -> Font { FFontResolver.textFont(pointSize: 15, weight: weight) }
    /// 17-point title token.
    static func titleS(weight: FFontWeight      = .semibold) -> Font { FFontResolver.textFont(pointSize: 17, weight: weight) }
    /// 18-point title token.
    static func titleM(weight: FFontWeight      = .semibold) -> Font { FFontResolver.textFont(pointSize: 18, weight: weight) }
    /// 20-point title token.
    static func titleL(weight: FFontWeight      = .semibold) -> Font { FFontResolver.textFont(pointSize: 20, weight: weight) }
    /// 24-point title token.
    static func titleXL(weight: FFontWeight     = .semibold) -> Font { FFontResolver.textFont(pointSize: 24, weight: weight) }
    /// 32-point title token.
    static func title2XL(weight: FFontWeight    = .semibold) -> Font { FFontResolver.textFont(pointSize: 32, weight: weight) }
    /// 40-point title token.
    static func title3XL(weight: FFontWeight    = .semibold) -> Font { FFontResolver.textFont(pointSize: 40, weight: weight) }
    /// 48-point title token.
    static func title4XL(weight: FFontWeight    = .semibold) -> Font { FFontResolver.textFont(pointSize: 48, weight: weight) }

    /// 8-point subtitle token.
    static func subtitle3XS(weight: FFontWeight = .regular) -> Font { FFontResolver.textFont(pointSize: 8, weight: weight) }
    /// 10-point subtitle token.
    static func subtitle2XS(weight: FFontWeight = .regular) -> Font { FFontResolver.textFont(pointSize: 10, weight: weight) }
    /// 11-point subtitle token.
    static func subtitleXS(weight: FFontWeight  = .regular) -> Font { FFontResolver.textFont(pointSize: 11, weight: weight) }
    /// 12-point subtitle token.
    static func subtitleS(weight: FFontWeight   = .regular) -> Font { FFontResolver.textFont(pointSize: 12, weight: weight) }
    /// 15-point subtitle token.
    static func subtitleM(weight: FFontWeight   = .regular) -> Font { FFontResolver.textFont(pointSize: 15, weight: weight) }
    /// 17-point subtitle token.
    static func subtitleL(weight: FFontWeight   = .regular) -> Font { FFontResolver.textFont(pointSize: 17, weight: weight) }
    /// 20-point subtitle token.
    static func subtitleXL(weight: FFontWeight  = .regular) -> Font { FFontResolver.textFont(pointSize: 20, weight: weight) }
    /// 24-point subtitle token.
    static func subtitle2XL(weight: FFontWeight = .regular) -> Font { FFontResolver.textFont(pointSize: 24, weight: weight) }
    /// 28-point subtitle token.
    static func subtitle3XL(weight: FFontWeight = .regular) -> Font { FFontResolver.textFont(pointSize: 28, weight: weight) }
    /// 32-point subtitle token.
    static func subtitle4XL(weight: FFontWeight = .regular) -> Font { FFontResolver.textFont(pointSize: 32, weight: weight) }

    /// 8-point body token.
    static func body3XS(weight: FFontWeight     = .regular) -> Font { FFontResolver.textFont(pointSize: 8, weight: weight) }
    /// 10-point body token.
    static func body2XS(weight: FFontWeight     = .regular) -> Font { FFontResolver.textFont(pointSize: 10, weight: weight) }
    /// 11-point body token.
    static func bodyXS(weight: FFontWeight      = .regular) -> Font { FFontResolver.textFont(pointSize: 11, weight: weight) }
    /// 12-point body token.
    static func bodyS(weight: FFontWeight       = .regular) -> Font { FFontResolver.textFont(pointSize: 12, weight: weight) }
    /// 14-point body token.
    static func bodyM(weight: FFontWeight       = .regular) -> Font { FFontResolver.textFont(pointSize: 14, weight: weight) }
    /// 15-point body token.
    static func bodyL(weight: FFontWeight       = .regular) -> Font { FFontResolver.textFont(pointSize: 15, weight: weight) }
    /// 17-point body token.
    static func bodyXL(weight: FFontWeight      = .regular) -> Font { FFontResolver.textFont(pointSize: 17, weight: weight) }
    /// 20-point body token.
    static func body2XL(weight: FFontWeight     = .regular) -> Font { FFontResolver.textFont(pointSize: 20, weight: weight) }
    /// 24-point body token.
    static func body3XL(weight: FFontWeight     = .regular) -> Font { FFontResolver.textFont(pointSize: 24, weight: weight) }
    /// 28-point body token.
    static func body4XL(weight: FFontWeight     = .regular) -> Font { FFontResolver.textFont(pointSize: 28, weight: weight) }

    /// 8-point label token.
    static func label3XS(weight: FFontWeight    = .regular) -> Font { FFontResolver.textFont(pointSize: 8, weight: weight) }
    /// 9-point label token.
    static func label2XS(weight: FFontWeight    = .regular) -> Font { FFontResolver.textFont(pointSize: 9, weight: weight) }
    /// 10-point label token.
    static func labelXS(weight: FFontWeight     = .regular) -> Font { FFontResolver.textFont(pointSize: 10, weight: weight) }
    /// 11-point label token.
    static func labelS(weight: FFontWeight      = .regular) -> Font { FFontResolver.textFont(pointSize: 11, weight: weight) }
    /// 13-point label token.
    static func labelM(weight: FFontWeight      = .regular) -> Font { FFontResolver.textFont(pointSize: 13, weight: weight) }
    /// 15-point label token.
    static func labelL(weight: FFontWeight      = .regular) -> Font { FFontResolver.textFont(pointSize: 15, weight: weight) }
    /// 17-point label token.
    static func labelXL(weight: FFontWeight     = .regular) -> Font { FFontResolver.textFont(pointSize: 17, weight: weight) }
    /// 19-point label token.
    static func label2XL(weight: FFontWeight    = .regular) -> Font { FFontResolver.textFont(pointSize: 19, weight: weight) }
    /// 22-point label token.
    static func label3XL(weight: FFontWeight    = .regular) -> Font { FFontResolver.textFont(pointSize: 22, weight: weight) }
    /// 26-point label token.
    static func label4XL(weight: FFontWeight    = .regular) -> Font { FFontResolver.textFont(pointSize: 26, weight: weight) }

    /// 8-point caption token.
    static func caption3XS(weight: FFontWeight  = .semibold) -> Font { FFontResolver.textFont(pointSize: 8, weight: weight) }
    /// 9-point caption token.
    static func caption2XS(weight: FFontWeight  = .semibold) -> Font { FFontResolver.textFont(pointSize: 9, weight: weight) }
    /// 10-point caption token.
    static func captionXS(weight: FFontWeight   = .semibold) -> Font { FFontResolver.textFont(pointSize: 10, weight: weight) }
    /// 11-point caption token.
    static func captionS(weight: FFontWeight    = .semibold) -> Font { FFontResolver.textFont(pointSize: 11, weight: weight) }
    /// 12-point caption token.
    static func captionM(weight: FFontWeight    = .semibold) -> Font { FFontResolver.textFont(pointSize: 12, weight: weight) }
    /// 14-point caption token.
    static func captionL(weight: FFontWeight    = .semibold) -> Font { FFontResolver.textFont(pointSize: 14, weight: weight) }
    /// 16-point caption token.
    static func captionXL(weight: FFontWeight   = .semibold) -> Font { FFontResolver.textFont(pointSize: 16, weight: weight) }
    /// 18-point caption token.
    static func caption2XL(weight: FFontWeight  = .semibold) -> Font { FFontResolver.textFont(pointSize: 18, weight: weight) }
    /// 20-point caption token.
    static func caption3XL(weight: FFontWeight  = .semibold) -> Font { FFontResolver.textFont(pointSize: 20, weight: weight) }
    /// 24-point caption token.
    static func caption4XL(weight: FFontWeight  = .semibold) -> Font { FFontResolver.textFont(pointSize: 24, weight: weight) }

    /// 10-point monospaced number token.
    static func number3XS(weight: FFontWeight   = .semibold) -> Font { FFontResolver.numberFont(pointSize: 10, weight: weight) }
    /// 11-point monospaced number token.
    static func number2XS(weight: FFontWeight   = .semibold) -> Font { FFontResolver.numberFont(pointSize: 11, weight: weight) }
    /// 12-point monospaced number token.
    static func numberXS(weight: FFontWeight    = .semibold) -> Font { FFontResolver.numberFont(pointSize: 12, weight: weight) }
    /// 14-point monospaced number token.
    static func numberS(weight: FFontWeight     = .semibold) -> Font { FFontResolver.numberFont(pointSize: 14, weight: weight) }
    /// 16-point monospaced number token.
    static func numberM(weight: FFontWeight     = .semibold) -> Font { FFontResolver.numberFont(pointSize: 16, weight: weight) }
    /// 20-point monospaced number token.
    static func numberL(weight: FFontWeight     = .semibold) -> Font { FFontResolver.numberFont(pointSize: 20, weight: weight) }
    /// 24-point monospaced number token.
    static func numberXL(weight: FFontWeight    = .semibold) -> Font { FFontResolver.numberFont(pointSize: 24, weight: weight) }
    /// 28-point monospaced number token.
    static func number2XL(weight: FFontWeight   = .semibold) -> Font { FFontResolver.numberFont(pointSize: 28, weight: weight) }
    /// 30-point monospaced number token.
    static func number3XL(weight: FFontWeight   = .semibold) -> Font { FFontResolver.numberFont(pointSize: 30, weight: weight) }
    /// 32-point monospaced number token.
    static func number4XL(weight: FFontWeight   = .semibold) -> Font { FFontResolver.numberFont(pointSize: 32, weight: weight) }

    /// 12-point system icon token.
    static func icon3XS(weight: FFontWeight     = .regular) -> Font { FFontResolver.iconFont(pointSize: 12, weight: weight) }
    /// 14-point system icon token.
    static func icon2XS(weight: FFontWeight     = .regular) -> Font { FFontResolver.iconFont(pointSize: 14, weight: weight) }
    /// 16-point system icon token.
    static func iconXS(weight: FFontWeight      = .regular) -> Font { FFontResolver.iconFont(pointSize: 16, weight: weight) }
    /// 20-point system icon token.
    static func iconS(weight: FFontWeight       = .regular) -> Font { FFontResolver.iconFont(pointSize: 20, weight: weight) }
    /// 24-point system icon token.
    static func iconM(weight: FFontWeight       = .regular) -> Font { FFontResolver.iconFont(pointSize: 24, weight: weight) }
    /// 28-point system icon token.
    static func iconL(weight: FFontWeight       = .regular) -> Font { FFontResolver.iconFont(pointSize: 28, weight: weight) }
    /// 35-point system icon token.
    static func iconXL(weight: FFontWeight      = .regular) -> Font { FFontResolver.iconFont(pointSize: 35, weight: weight) }
    /// 40-point system icon token.
    static func icon2XL(weight: FFontWeight     = .regular) -> Font { FFontResolver.iconFont(pointSize: 40, weight: weight) }
    /// 48-point system icon token.
    static func icon3XL(weight: FFontWeight     = .regular) -> Font { FFontResolver.iconFont(pointSize: 48, weight: weight) }
    /// 64-point system icon token.
    static func icon4XL(weight: FFontWeight     = .regular) -> Font { FFontResolver.iconFont(pointSize: 64, weight: weight) }
}
