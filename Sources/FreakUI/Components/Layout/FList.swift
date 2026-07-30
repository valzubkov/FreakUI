//
//  FList.swift
//  FreakUI
//

import SwiftUI

/// Selects the background used by the first alternating row.
public enum FListAlternatingStart: CaseIterable, Sendable, Equatable {
    case primary
    case secondary
}

/// Selects plain, card, separated, or alternating sibling presentation.
public enum FListPresentation: Sendable {
    case plain
    case cards(appearance: FSurfaceAppearance)
    case separated
    case alternating(startingWith: FListAlternatingStart = .primary)
}

/// A `LazyVStack`-backed collection that owns sibling-dependent row presentation.
///
/// ```swift
/// FList(transactions, presentation: .separated) { transaction in
///     FTransactionRow(
///         title: transaction.title,
///         amount: .decimal(transaction.amount),
///         date: .date(transaction.date)
///     )
/// }
/// ```
public struct FList<Data, ID, RowContent>: View
where Data: RandomAccessCollection, ID: Hashable, RowContent: View {
    private let data: Data
    private let id: KeyPath<Data.Element, ID>
    private let presentation: FListPresentation
    private let rowContent: (Data.Element) -> RowContent

    /// Creates a list from a random-access collection and explicit identity key path.
    public init(
        _ data: Data,
        id: KeyPath<Data.Element, ID>,
        presentation: FListPresentation = .plain,
        @ViewBuilder rowContent: @escaping (Data.Element) -> RowContent
    ) {
        self.data = data
        self.id = id
        self.presentation = presentation
        self.rowContent = rowContent
    }

    public var body: some View {
        LazyVStack(spacing: spacing) {
            ForEach(indexedElements) { indexed in
                row(indexed.element, index: indexed.index)
            }
        }
    }

    private var indexedElements: [FIndexedElement<ID, Data.Element>] {
        Array(data.enumerated()).map { index, element in
            FIndexedElement(id: element[keyPath: id], index: index, element: element)
        }
    }

    @ViewBuilder
    private func row(_ element: Data.Element, index: Int) -> some View {
        switch presentation {
        case .plain:
            rowContent(element)
        case let .cards(appearance):
            rowContent(element)
                .fSurface(appearance, cornerRadius: .radiusXS)
        case .separated:
            VStack(spacing: 0) {
                rowContent(element)
                if index < data.count - 1 { Divider() }
            }
        case let .alternating(start):
            rowContent(element)
                .background(alternatingColor(index: index, start: start))
        }
    }

    private var spacing: CGFloat {
        if case .cards = presentation { return .paddingS }
        return 0
    }

    private func alternatingColor(index: Int, start: FListAlternatingStart) -> Color {
        let primaryAtEven = start == .primary
        let usePrimary = index.isMultiple(of: 2) == primaryAtEven
        return usePrimary ? .primaryBackground : .secondaryBackground
    }
}

private struct FIndexedElement<ID: Hashable, Element>: Identifiable {
    let id: ID
    let index: Int
    let element: Element
}

public extension FList where Data.Element: Identifiable, ID == Data.Element.ID {
    /// Creates a list using each element's existing `Identifiable` identity.
    init(
        _ data: Data,
        presentation: FListPresentation = .plain,
        @ViewBuilder rowContent: @escaping (Data.Element) -> RowContent
    ) {
        self.init(data, id: \.id, presentation: presentation, rowContent: rowContent)
    }
}
