//
//  FWrappers+iOS.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 18.03.2025.
//

import SwiftUI

#if os(iOS)

struct FPreviewWrapper<Content: View>: View {
    let title: String
    let content: Content
    
    init(
        title: String,
        @ViewBuilder content: () -> Content
    ) {
        self.title = title
        self.content = content()
    }
    
    var body: some View {
        NavigationStack {
            FViewLayout(hierarchy: .parent, title: title, displayMode: .large) {
                VStack(spacing: 12) {
                    content
                }
                .paddings(left: 16, right: 16, top: 24, bottom: 0)
            }
        }
    }
}

#endif
