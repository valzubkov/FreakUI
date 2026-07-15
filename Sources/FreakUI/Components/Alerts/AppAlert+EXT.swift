//
//  AppAlert.swift
//  SwiftfulFirebasePackagesExample
//
//  Created by Nick Sarno on 4/18/24.
//

import SwiftUI

/// Two types of ``AnyAppAlert``
///
///  > Warning:
/// This object is expected to be deprecated in the future, use with caution. Migration instructions will be provided in the release notes.
public enum AlertType {
    case alert
    case confirmationDialog
}

/// Protocol for ``AnyAppAlert``
///
///  > Warning:
/// This object is expected to be deprecated in the future, use with caution. Migration instructions will be provided in the release notes.
public protocol AppAlert {
    var title: String { get }
    var subtitle: String? { get }
    var buttons: AnyView { get }
}

/// Main structure of ``AnyAppAlert``
/// 
///  > Warning:
/// This object is expected to be deprecated in the future, use with caution. Migration instructions will be provided in the release notes.
public struct AnyAppAlert: AppAlert {
    public var title: String
    public var subtitle: String? = nil
    public var buttons: AnyView = {
        AnyView(
            Button("OK", action: {
                
            })
        )
    }()
    
    public init(
        title: String,
        subtitle: String? = nil,
        buttons: AnyView? = nil
    ) {
        self.title = title
        self.subtitle = subtitle
        self.buttons = buttons ?? {
            AnyView(
                Button("OK", action: {
                    
                })
            )
        }()
    }
    
    public init(
        error: Error
    ) {
        self.init(title: "Error", subtitle: error.localizedDescription, buttons: nil)
    }
}

private struct CustomAlertModifier<Alert: AppAlert>: ViewModifier {
    private let type: AlertType
    @Binding private var alert: Alert?
    @State private var isPresented: Bool

    init(type: AlertType, alert: Binding<Alert?>) {
        self.type = type
        self._alert = alert
        self._isPresented = State(initialValue: alert.wrappedValue != nil)
    }

    @ViewBuilder
    private func presentation(content: Content) -> some View {
        switch type {
        case .alert:
            content
                .alert(alert?.title ?? "Error", isPresented: $isPresented, actions: {
                    alert?.buttons
                }, message: {
                    if let subtitle = alert?.subtitle {
                        Text(subtitle)
                    }
                })
        case .confirmationDialog:
            content
                .confirmationDialog(alert?.title ?? "Error", isPresented: $isPresented, actions: {
                    alert?.buttons
                }, message: {
                    if let subtitle = alert?.subtitle {
                        Text(subtitle)
                    }
                })
        }
    }

    func body(content: Content) -> some View {
        presentation(content: content)
            .onChange(of: alert != nil, initial: true) { _, hasAlert in
                isPresented = hasAlert
            }
            .onChange(of: isPresented) { _, isPresented in
                if !isPresented {
                    alert = nil
                }
            }
    }
}

public extension View {
    func showCustomAlert<T: AppAlert>(type: AlertType = .alert, alert: Binding<T?>) -> some View {
        modifier(CustomAlertModifier(type: type, alert: alert))
    }
}
