//
//  Alerts+macOS.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 01.12.2024.
//

import SwiftUI

#if os(macOS)

/// Main structure of ``ToolTipNSView``
/// 
///  > Warning:
/// This object is expected to be deprecated in the future, use with caution. Migration instructions will be provided in the release notes.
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
