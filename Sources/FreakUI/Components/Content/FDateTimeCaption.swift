//
//  FDateTimeCaption.swift
//  FreakUI
//

import SwiftUI

/// Selects date, time, or combined temporal caption content.
public enum FDateTimeCaptionContent: CaseIterable, Sendable {
    case date
    case time
    case dateAndTime
}

/// A compact, pre-styled temporal caption for cards and data surfaces.
public struct FDateTimeCaption: View {
    private let date: Date
    private let content: FDateTimeCaptionContent
    private let dateFormat: FDateFormat
    private let timeFormat: FTimeFormat
    private let size: FComponentSize

    /// Creates a date, time, or combined caption with explicit temporal formats.
    public init(
        _ date: Date,
        content: FDateTimeCaptionContent = .dateAndTime,
        dateFormat: FDateFormat = .dayMonth,
        timeFormat: FTimeFormat = .hourMinute,
        size: FComponentSize = .medium
    ) {
        self.date = date
        self.content = content
        self.dateFormat = dateFormat
        self.timeFormat = timeFormat
        self.size = size
    }

    public var body: some View {
        Text(text)
            .font(size.captionFont)
            .foregroundStyle(.secondaryFont)
            .accessibilityLabel(text)
    }

    private var text: String {
        switch content {
        case .date: dateFormat.string(from: date)
        case .time: timeFormat.string(from: date)
        case .dateAndTime:
            "\(dateFormat.string(from: date)) · \(timeFormat.string(from: date))"
        }
    }
}
