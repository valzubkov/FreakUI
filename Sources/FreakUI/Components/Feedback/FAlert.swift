//
//  FAlert.swift
//  FreakUI
//

import SwiftUI

/// Localized literal or verbatim runtime text used by `FAlert`.
public enum FAlertText: ExpressibleByStringLiteral {
    case localized(LocalizedStringKey)
    case verbatim(String)

    /// Treats a string literal as a localizable alert value.
    public init(stringLiteral value: String) {
        self = .localized(LocalizedStringKey(value))
    }

    var text: Text {
        switch self {
        case let .localized(key): Text(key)
        case let .verbatim(value): Text(verbatim: value)
        }
    }
}

/// Selects native alert or confirmation-dialog presentation.
public enum FAlertPresentation {
    case alert(inputs: [FAlertInput] = [])
    case confirmationDialog(titleVisibility: Visibility = .automatic)
}

/// Describes a text input rendered by an alert presentation.
public enum FAlertInput {
    case text(
        title: FAlertText,
        text: Binding<String>,
        prompt: FAlertText? = nil,
        capitalization: FInputCapitalization? = .sentences,
        autocorrectionDisabled: Bool = false
    )
    case secure(
        title: FAlertText,
        text: Binding<String>,
        prompt: FAlertText? = nil
    )
}

/// A typed alert action with a native role and live enabled state.
public struct FAlertAction: Identifiable {
    /// Stable identity for native action rendering.
    public let id: UUID
    /// Localized or verbatim action title.
    public let title: FAlertText
    /// Optional native cancel or destructive role.
    public let role: ButtonRole?
    private let enabled: @MainActor () -> Bool
    let action: @MainActor () -> Void

    /// Creates an action whose enabled state is evaluated while presented.
    public init(
        _ title: FAlertText,
        role: ButtonRole? = nil,
        isEnabled: @escaping @MainActor () -> Bool = { true },
        action: @escaping @MainActor () -> Void
    ) {
        self.id = UUID()
        self.title = title
        self.role = role
        self.enabled = isEnabled
        self.action = action
    }

    @MainActor
    var isEnabled: Bool { enabled() }
}

/// A typed model shared by alerts and confirmation dialogs.
///
/// ```swift
/// alert = FAlert(
///     title: "Delete item?",
///     message: "This cannot be undone.",
///     presentation: .confirmationDialog(),
///     actions: [
///         FAlertAction("Delete", role: .destructive) { deleteItem() },
///         FAlertAction("Cancel", role: .cancel) {}
///     ]
/// )
/// ```
public struct FAlert: Identifiable {
    /// Stable identity used to present and replace an alert request.
    public let id: UUID
    /// Localized or verbatim alert title.
    public let title: FAlertText
    /// Optional localized or verbatim supporting message.
    public let message: FAlertText?
    /// Native alert or confirmation-dialog presentation.
    public let presentation: FAlertPresentation
    /// Typed actions rendered by the native presentation.
    public let actions: [FAlertAction]
    let onDismiss: (@MainActor () -> Void)?

    /// Creates an alert or confirmation-dialog model.
    ///
    /// Empty `actions` receive a default OK action. Inputs belong to the
    /// `.alert(inputs:)` presentation and cannot be supplied to a confirmation dialog.
    public init(
        id: UUID = UUID(),
        title: FAlertText,
        message: FAlertText? = nil,
        presentation: FAlertPresentation = .alert(),
        actions: [FAlertAction] = [],
        onDismiss: (@MainActor () -> Void)? = nil
    ) {
        self.id = id
        self.title = title
        self.message = message
        self.presentation = presentation
        self.actions = actions.isEmpty ? [FAlertAction("OK", action: {})] : actions
        self.onDismiss = onDismiss
    }

    /// Creates a standard error alert from `localizedDescription`.
    public init(
        error: any Error,
        onDismiss: (@MainActor () -> Void)? = nil
    ) {
        self.init(
            title: "Error",
            message: .verbatim(error.localizedDescription),
            onDismiss: onDismiss
        )
    }
}

public extension View {
    /// Presents the bound FreakUI alert model. Assign `nil` to dismiss it.
    func fAlert(item: Binding<FAlert?>) -> some View {
        modifier(FAlertPresenter(item: item))
    }
}

private struct FAlertPresenter: ViewModifier {
    @Binding var item: FAlert?
    @State private var lastPresented: FAlert?

    func body(content: Content) -> some View {
        content
            .modifier(FNativeAlertPresenter(item: $item))
            .modifier(FConfirmationPresenter(item: $item))
            .onChange(of: item?.id, initial: true) { oldID, newID in
                if oldID != nil, oldID != newID {
                    lastPresented?.onDismiss?()
                }
                lastPresented = item
            }
    }
}

private struct FNativeAlertPresenter: ViewModifier {
    @Binding var item: FAlert?

    func body(content: Content) -> some View {
        content.alert(
            item?.title.text ?? Text(""),
            isPresented: alertPresented
        ) {
            if case let .alert(inputs) = item?.presentation {
                ForEach(Array(inputs.enumerated()), id: \.offset) { _, input in
                    inputView(input)
                }
            }
            ForEach(item?.actions ?? []) { action in
                Button(role: action.role) {
                    action.action()
                } label: {
                    action.title.text
                }
                .disabled(!action.isEnabled)
            }
        } message: {
            if let message = item?.message { message.text }
        }
    }

    private var alertPresented: Binding<Bool> {
        Binding(
            get: {
                guard let item else { return false }
                if case .alert = item.presentation { return true }
                return false
            },
            set: { if !$0 { item = nil } }
        )
    }

    @ViewBuilder
    private func inputView(_ input: FAlertInput) -> some View {
        switch input {
        case let .text(title, text, prompt, capitalization, autocorrectionDisabled):
            TextField(text: text, prompt: prompt?.text) {
                title.text
            }
            .fInputCapitalization(capitalization)
            .autocorrectionDisabled(autocorrectionDisabled)
        case let .secure(title, text, prompt):
            SecureField(text: text, prompt: prompt?.text) {
                title.text
            }
        }
    }
}

private struct FConfirmationPresenter: ViewModifier {
    @Binding var item: FAlert?

    func body(content: Content) -> some View {
        content.confirmationDialog(
            item?.title.text ?? Text(""),
            isPresented: confirmationPresented,
            titleVisibility: titleVisibility
        ) {
            ForEach(item?.actions ?? []) { action in
                Button(role: action.role) {
                    action.action()
                } label: {
                    action.title.text
                }
                .disabled(!action.isEnabled)
            }
        } message: {
            if let message = item?.message { message.text }
        }
    }

    private var confirmationPresented: Binding<Bool> {
        Binding(
            get: {
                guard let item else { return false }
                if case .confirmationDialog = item.presentation { return true }
                return false
            },
            set: { if !$0 { item = nil } }
        )
    }

    private var titleVisibility: Visibility {
        if case let .confirmationDialog(visibility) = item?.presentation { return visibility }
        return .automatic
    }
}
