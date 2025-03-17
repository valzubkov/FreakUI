//
//  FSection.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 16.02.2025.
//

import SwiftUI

public enum FSectionType {
    case plain
    case withNavigation
}

public enum FSectionHeadingStyle {
    case title
    case titleAndSubtitle
    case label
}

/// Layout with heading of ``FSectionHeadingStyle`` and content, that can be scrolled horizontally
///
/// ``FSectionType``:
/// - plain, withNavigation
///
/// ``FSectionHeadingStyle``:
/// - title, titleAndSubtitle, label
///
/// > Note:
/// Subtitle is optional. If you only need Title, choose ``.title`` option of ``FSectionHeadingStyle`` and remove subtitle paremeter from the call.
///
/// > Note:
/// navigateTo is optional. If you choose ``.plain`` option of ``FSectionType``, you don't need this parametr in the call.
///
/// > Tip:
/// If content should be scrolled horizontally, applying ``.horizontalScrollEffect()`` for the content is suggested
///
/// ```swift
///FSection(
///    type: .withNavigation,
///    style: .titleAndSubtitle,
///    title: "Title",
///    subtitle: "Subtitle",
///    isHorizontalScroll: true,
///    isDisabled: // condition to disable the naviagtion
///) {
///    // content as any view
///} navigateTo: {
///    // for use with NavigatiionStack:
///    path.append(Destinations.destination)
///}
///```
public struct FSection<Content: View>: View {
    private let type: FSectionType
    private let style: FSectionHeadingStyle
    private let title: String
    private let subtitle: String?
    private let spacing: CGFloat
    private let content: Content
    private let navigateTo: (() -> Void)?
    private let isHorizontalScroll: Bool
    private let isDisabled: Bool?
    
    public init(
        type: FSectionType,
        style: FSectionHeadingStyle,
        title: String,
        subtitle: String? = nil,
        spacing: CGFloat,
        isHorizontalScroll: Bool = true,
        isDisabled: Bool,
        @ViewBuilder content: () -> Content,
        navigateTo: @escaping () -> Void
    ) {
        self.type = type
        self.style = style
        self.title = title
        self.subtitle = subtitle
        self.spacing = spacing
        self.content = content()
        self.navigateTo = navigateTo
        self.isHorizontalScroll = isHorizontalScroll
        self.isDisabled = isDisabled
    }
    
    public init(
        type: FSectionType,
        style: FSectionHeadingStyle,
        title: String,
        subtitle: String? = nil,
        spacing: CGFloat,
        isHorizontalScroll: Bool = true,
        @ViewBuilder content: () -> Content
    ) {
        self.type = type
        self.style = style
        self.title = title
        self.subtitle = subtitle
        self.spacing = spacing
        self.content = content()
        self.navigateTo = nil
        self.isHorizontalScroll = isHorizontalScroll
        self.isDisabled = nil
    }
    
    /// Defines heading style based on ``FSectionHeadingStyle``
    @ViewBuilder
    private var headingContent: some View {
        switch style {
        case .title:
            if type == .withNavigation && !(isDisabled ?? true) {
                FTitle(
                    style: .title,
                    type: .withNavigation,
                    size: .medium,
                    uppercased: false,
                    color: .primaryFont,
                    label: title
                )
            } else {
                FTitle(
                    style: .title,
                    type: .plain,
                    size: .medium,
                    uppercased: false,
                    color: .primaryFont,
                    label: title
                )
            }
        case .titleAndSubtitle:
            VStack(alignment: .leading, spacing: 4) {
                if type == .withNavigation && !(isDisabled ?? true) {
                    FTitle(
                        style: .title,
                        type: .withNavigation,
                        size: .medium,
                        uppercased: false,
                        color: .primaryFont,
                        label: title
                    )
                } else {
                    FTitle(
                        style: .title,
                        type: .plain,
                        size: .medium,
                        uppercased: false,
                        color: .primaryFont,
                        label: title
                    )
                }
                FTitle(
                    style: .subtitle,
                    type: .plain,
                    size: .small,
                    uppercased: false,
                    color: .secondaryFont,
                    label: subtitle ?? ""
                )
            }
        case .label:
            if type == .withNavigation && !(isDisabled ?? true) {
                FTitle(
                    style: .label,
                    type: .withNavigation,
                    size: .medium,
                    uppercased: true,
                    color: .primaryFont,
                    label: title
                )
            } else {
                FTitle(
                    style: .label,
                    type: .plain,
                    size: .medium,
                    uppercased: true,
                    color: .primaryFont,
                    label: title
                )
            }
        }
    }
    
    /// Defines whether to navigate or not based on ``FSectionType``
    @ViewBuilder
    private var heading: some View {
        if type == .withNavigation {
            Button {
                navigateTo?()
            } label: {
                headingContent
            }
            .disabled(isDisabled ?? false)
        } else {
            headingContent
        }
    }
    
    /// Defines wheter or not to scroll content horizontally
    @ViewBuilder
    private var contentPlacement: some View {
        if isHorizontalScroll {
            VStack(spacing: spacing) {
                heading
                    .paddings(left: 16, right: 0, top: 0, bottom: 0)
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack {
                        content
                    }
                    .scrollTargetLayout()
                }
                .scrollClipDisabled()
                .contentMargins(.horizontal, 16.0, for: .scrollContent)
                .scrollTargetBehavior(.viewAligned)
            }
        } else {
            VStack(spacing: spacing) {
                heading
                content
            }
        }
    }
    
    public var body: some View {
        contentPlacement
    }
}
