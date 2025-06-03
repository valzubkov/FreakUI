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

public extension View {
    @ViewBuilder func showCustomAlert<T: AppAlert>(type: AlertType = .alert, alert: Binding<T?>) -> some View {
        switch type {
        case .alert:
            self
                .alert(alert.wrappedValue?.title ?? "Error", isPresented: Binding(value: alert), actions: {
                    alert.wrappedValue?.buttons
                }, message: {
                    if let subtitle = alert.wrappedValue?.subtitle {
                        Text(subtitle)
                    }
                })
        case .confirmationDialog:
            self
                .confirmationDialog(alert.wrappedValue?.title ?? "Error", isPresented: Binding(value: alert), actions: {
                    alert.wrappedValue?.buttons
                }, message: {
                    if let subtitle = alert.wrappedValue?.subtitle {
                        Text(subtitle)
                    }
                })
        }
    }
}

fileprivate extension Binding where Value == Bool {
    init<T>(value: Binding<T?>) {
        self.init {
            value.wrappedValue != nil
        } set: { newValue in
            if !newValue {
                value.wrappedValue = nil
            }
        }
    }
}
