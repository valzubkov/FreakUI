//
//  Alerts+macOS.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 01.12.2024.
//

import SwiftUI

#if os(macOS)

public struct ToolTipNSView: NSViewRepresentable {
    public var toolTipText: String
    
    public init(
        toolTipText: String
    ) {
        self.toolTipText = toolTipText
    }
    
    public func makeNSView(context: Context) -> NSView {
        let view = NSView()
        view.toolTip = toolTipText
        return view
    }
    
    public func updateNSView(_ nsView: NSView, context: Context) {
        nsView.toolTip = toolTipText
    }
}

#endif
