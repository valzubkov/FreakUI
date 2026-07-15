//
//  Captions.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 15.12.2024.
//

import SwiftUI

public enum DateTimeAndDurationCaptionType {
    case complete
    case noDuration
}

/// Caption for date an duration of the event
///
///  > Warning:
/// This object is expected to be deprecated in the future, use with caution. Migration instructions will be provided in the release notes.
public struct DateTimeAndDurationCaption: View {
    private let type: DateTimeAndDurationCaptionType
    
    private let date: String
    private let time: String
    private let duration: String?
    
    public init(
        type: DateTimeAndDurationCaptionType,
        date: String,
        time: String,
        duration: String?
    ) {
        self.type = type
        self.date = date
        self.time = time
        self.duration = duration
    }
    
    @ViewBuilder
    private var dateTimeView: some View {
        HStack(spacing: 2) {
            Text(date)
            Text("at")
            Text(time)
        }
    }
    
    @ViewBuilder
    private var content: some View {
        HStack {
            dateTimeView
            Spacer()
            if type == .complete {
                Text(duration ?? "No duration")
            }
        }
        .font(.captionM(weight: .semibold))
        .foregroundStyle(.secondaryFont)
    }
    
    public var body: some View {
        content
    }
}
