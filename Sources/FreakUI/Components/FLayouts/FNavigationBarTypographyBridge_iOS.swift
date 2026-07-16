//
//  FNavigationBarTypographyBridge_iOS.swift
//  FreakUI
//

#if os(iOS)

import SwiftUI
import UIKit

/// Applies FreakUI typography after SwiftUI has created and configured the
/// concrete navigation controller for the current navigation destination.
@MainActor
struct FNavigationBarTypographyBridge: UIViewControllerRepresentable {
    let foregroundColor: UIColor
    let tintColor: UIColor?
    let withSeparator: Bool

    func makeUIViewController(context: Context) -> Controller {
        Controller(
            foregroundColor: foregroundColor,
            tintColor: tintColor,
            withSeparator: withSeparator
        )
    }

    func updateUIViewController(
        _ controller: Controller,
        context: Context
    ) {
        controller.update(
            foregroundColor: foregroundColor,
            tintColor: tintColor,
            withSeparator: withSeparator
        )
    }
}

extension FNavigationBarTypographyBridge {
    @MainActor
    final class Controller: UIViewController {
        private var foregroundColor: UIColor
        private var tintColor: UIColor?
        private var withSeparator: Bool

        init(
            foregroundColor: UIColor,
            tintColor: UIColor?,
            withSeparator: Bool
        ) {
            self.foregroundColor = foregroundColor
            self.tintColor = tintColor
            self.withSeparator = withSeparator
            super.init(nibName: nil, bundle: nil)
        }

        @available(*, unavailable)
        required init?(coder: NSCoder) {
            fatalError("init(coder:) has not been implemented")
        }

        override func loadView() {
            let view = UIView(frame: .zero)
            view.backgroundColor = .clear
            view.isUserInteractionEnabled = false
            view.accessibilityElementsHidden = true
            self.view = view
        }

        override func didMove(toParent parent: UIViewController?) {
            super.didMove(toParent: parent)
            applyTypography()
        }

        override func viewWillAppear(_ animated: Bool) {
            super.viewWillAppear(animated)
            applyTypography()
        }

        override func viewDidAppear(_ animated: Bool) {
            super.viewDidAppear(animated)
            applyTypography()
        }

        func update(
            foregroundColor: UIColor,
            tintColor: UIColor?,
            withSeparator: Bool
        ) {
            self.foregroundColor = foregroundColor
            self.tintColor = tintColor
            self.withSeparator = withSeparator
            applyTypography()
        }

        private func applyTypography() {
            guard let navigationBar = nearestNavigationController()?.navigationBar else {
                return
            }

            FreakNativeTypography.applyNavigationBarTypography(
                to: navigationBar,
                foregroundColor: foregroundColor,
                tintColor: tintColor,
                withSeparator: withSeparator
            )
        }

        private func nearestNavigationController() -> UINavigationController? {
            if let navigationController {
                return navigationController
            }

            var responder: UIResponder? = view

            while let nextResponder = responder?.next {
                if let navigationController = nextResponder as? UINavigationController {
                    return navigationController
                }

                if let viewController = nextResponder as? UIViewController,
                   let navigationController = viewController.navigationController {
                    return navigationController
                }

                responder = nextResponder
            }

            return nil
        }
    }
}

#endif
