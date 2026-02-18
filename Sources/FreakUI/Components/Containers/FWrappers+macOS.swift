//
//  FWrappers+macOS.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 18.03.2025.
//

import SwiftUI

#if os(macOS)

/// Utility container for the preview for the macOS simulators
///
///  > Important:
/// This object is expected to be updated and restructured in the future, use with caution.
public struct FPreviewWrapper<Content: View>: View {
    private let title: String
    private let content: Content
    
    public init(
        title: String,
        @ViewBuilder content: () -> Content
    ) {
        self.title = title
        self.content = content()
    }
    
    public var body: some View {
        NavigationStack {
            FViewLayout(hierarchy: .parent, title: title) {
                content
            }
        }
    }
}

#endif
