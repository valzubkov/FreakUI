//
//  Titles+macOS.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 02.12.2024.
//

import SwiftUI

#if os(macOS)

/// Deprecated Heading for the Table on macOS, use ``FTableHeader`` instead
public struct TableHeading: View {
    public init() {}
    
    public var body: some View {
        VStack(spacing: 8) {
            HStack(spacing: 8) {
                HStack {
                    FTitle(
                        style: .title,
                        type: .plain,
                        size: .medium,
                        uppercased: false,
                        label: "Category",
                        labelColor: .primaryAccent
                    )
                    .paddings(left: 8, right: 0, top: 0, bottom: 0)
                    .frame(height: 45.0)
                    .background(.secondaryBackground)
                    .cornerRadius(4, corners: [.all])
                }
                HStack {
                    FTitle(
                        style: .title,
                        type: .plain,
                        size: .medium,
                        uppercased: false,
                        label: "Name",
                        labelColor: .primaryAccent
                    )
                    .paddings(left: 8, right: 0, top: 0, bottom: 0)
                    .frame(height: 45.0)
                    .background(.secondaryBackground)
                    .cornerRadius(4, corners: [.all])
                }
                HStack {
                    FTitle(
                        style: .title,
                        type: .plain,
                        size: .medium,
                        uppercased: false,
                        label: "Price",
                        labelColor: .primaryAccent
                    )
                    .paddings(left: 8, right: 0, top: 0, bottom: 0)
                    .frame(height: 45.0)
                    .background(.secondaryBackground)
                    .cornerRadius(4, corners: [.all])
                }
                HStack {
                    FTitle(
                        style: .title,
                        type: .plain,
                        size: .medium,
                        uppercased: false,
                        label: "Date",
                        labelColor: .primaryAccent
                    )
                    .paddings(left: 8, right: 0, top: 0, bottom: 0)
                    .frame(height: 45.0)
                    .background(.secondaryBackground)
                    .cornerRadius(4, corners: [.all])
                }
            }
        }
        .padding(.bottom, 16)
    }
}

#endif
