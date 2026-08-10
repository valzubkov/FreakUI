//
//  FToast.swift
//  FreakUI
//

import SwiftUI
import Accessibility

/// The semantic status and default icon of a toast request.
public enum FToastStyle: CaseIterable, Sendable {
    case standard
    case success
    case warning
    case error
}

/// Selects the style's default icon, a custom SF Symbol name, or no toast icon.
public enum FToastIcon: Sendable {
    case styleDefault
    case custom(String)
    case hidden
}

/// Selects a fast, short, standard, or long display duration.
public enum FToastDuration: CaseIterable, Sendable {
    case fast
    case short
    case standard
    case long
}

/// Places and animates a toast from the top-left, top-center, or top-right.
public enum FToastPlacement: CaseIterable, Sendable {
    case topLeft
    case topCenter
    case topRight
}

/// Keeps toast icons monochrome or applies restrained semantic color.
public enum FToastColorStyle: CaseIterable, Sendable, Equatable {
    case monochrome
    case colored
}

/// Selects a glass surface or an inverted bold surface.
public enum FToastAppearance: CaseIterable, Sendable, Equatable {
    case glass
    case bold
}

/// Queues display-only toast requests for sequential presentation.
@MainActor
public final class FToastManager: ObservableObject {
    /// Shared process-wide toast queue.
    public static let shared = FToastManager()

    @Published fileprivate var current: FToastRequest?
    private var queue: [FToastRequest] = []
    private var presentationTask: Task<Void, Never>?

    private init() {}

    var currentMessage: String? { current?.message }
    var queuedCount: Int { queue.count }

    /// Enqueues a toast request for sequential presentation.
    public func show(
        _ message: String,
        style: FToastStyle = .standard,
        icon: FToastIcon = .styleDefault,
        duration: FToastDuration = .standard
    ) {
        let request = FToastRequest(
            id: UUID(),
            message: message,
            style: style,
            icon: icon,
            duration: duration
        )

        if current == nil {
            present(request)
        } else {
            queue.append(request)
        }
    }

    /// Dismisses the visible toast and advances to the next queued request.
    public func dismiss() {
        presentationTask?.cancel()
        presentationTask = nil
        current = nil
        presentNextIfNeeded()
    }

    /// Dismisses the visible toast and clears every queued request.
    public func dismissAll() {
        presentationTask?.cancel()
        presentationTask = nil
        queue.removeAll()
        current = nil
    }

    private func present(_ request: FToastRequest) {
        current = request
        presentationTask = Task { [weak self] in
            try? await Task.sleep(for: .seconds(request.duration.seconds))
            guard !Task.isCancelled else { return }
            guard self?.current?.id == request.id else { return }
            self?.current = nil
            self?.presentNextIfNeeded()
        }
    }

    private func presentNextIfNeeded() {
        guard current == nil, !queue.isEmpty else { return }
        present(queue.removeFirst())
    }
}

/// A self-positioning, display-only renderer for `FToastManager`.
///
/// Place one renderer above the app's root content, then enqueue messages from
/// any main-actor call site.
///
/// ```swift
/// ZStack {
///     AppContent()
///     FToast(placement: .topCenter, appearance: .glass)
/// }
///
/// FToastManager.shared.show("Saved", style: .success)
/// ```
public struct FToast: View {
    @ObservedObject private var manager = FToastManager.shared
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @Environment(\.colorScheme) private var colorScheme

    private let colorStyle: FToastColorStyle
    private let placement: FToastPlacement
    private let appearance: FToastAppearance
    private let size: FComponentSize

    /// Creates the root toast renderer with explicit color, placement, and surface choices.
    public init(
        colorStyle: FToastColorStyle = .monochrome,
        placement: FToastPlacement = .topLeft,
        appearance: FToastAppearance = .glass,
        size: FComponentSize = .medium
    ) {
        self.colorStyle = colorStyle
        self.placement = placement
        self.appearance = appearance
        self.size = size
    }

    public var body: some View {
        ZStack(alignment: placement.alignment) {
            if let toast = manager.current {
                toastView(toast)
                    .transition(reduceMotion ? .opacity : placement.transition)
                    .id(toast.id)
                    .onAppear {
                        AccessibilityNotification.Announcement(toast.message).post()
                    }
            }
        }
        .animation(.easeInOut(duration: 0.25), value: manager.current?.id)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: placement.alignment)
        .padding(.horizontal, .paddingStandard)
        .padding(.top, .paddingStandard)
        .allowsHitTesting(false)
    }

    private func toastView(_ toast: FToastRequest) -> some View {
        HStack(alignment: .top, spacing: size.compactGap) {
            if let icon = toast.iconName {
                Image(systemName: icon)
                    .font(size.iconFont)
                    .foregroundStyle(iconColor(toast))
                    .accessibilityHidden(true)
            }
            Text(toast.message)
                .font(size.bodyFont)
                .foregroundStyle(contentColor)
                .multilineTextAlignment(placement.textAlignment)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(.horizontal, size.horizontalPadding)
        .padding(.vertical, size.verticalPadding)
        .modifier(FToastSurface(appearance: appearance, size: size, colorScheme: colorScheme))
        .accessibilityElement(children: .combine)
        .accessibilityLabel(toast.message)
    }

    private func iconColor(_ toast: FToastRequest) -> Color {
        colorStyle == .colored ? toast.style.color : contentColor
    }

    private var contentColor: Color {
        switch appearance {
        case .glass: .primaryFont
        case .bold: colorScheme == .light ? .white : .black
        }
    }
}

fileprivate struct FToastRequest: Identifiable {
    let id: UUID
    let message: String
    let style: FToastStyle
    let icon: FToastIcon
    let duration: FToastDuration

    var iconName: String? {
        switch icon {
        case .styleDefault: style.defaultIcon
        case let .custom(icon): icon
        case .hidden: nil
        }
    }
}

private struct FToastSurface: ViewModifier {
    let appearance: FToastAppearance
    let size: FComponentSize
    let colorScheme: ColorScheme

    @ViewBuilder
    func body(content: Content) -> some View {
        switch appearance {
        case .glass:
            if #available(iOS 26.0, macOS 26.0, *) {
                content.glassEffect(.regular, in: RoundedRectangle(cornerRadius: size.cornerRadius))
            } else {
                content.background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: size.cornerRadius))
            }
        case .bold:
            content.background(
                colorScheme == .light ? Color.black : Color.white,
                in: RoundedRectangle(cornerRadius: size.cornerRadius)
            )
        }
    }
}

private extension FToastDuration {
    var seconds: Double {
        switch self {
        case .fast: 1
        case .short: 1.5
        case .standard: 2.5
        case .long: 4
        }
    }
}

private extension FToastStyle {
    var defaultIcon: String {
        switch self {
        case .standard, .success: "checkmark"
        case .warning: "exclamationmark.triangle.fill"
        case .error: "xmark"
        }
    }
}

@MainActor
private extension FToastStyle {
    var color: Color {
        switch self {
        case .standard: .primaryAccent
        case .success: .primaryGreen
        case .warning: .primaryYellow
        case .error: .primaryRed
        }
    }
}

private extension FToastPlacement {
    var alignment: Alignment {
        switch self {
        case .topLeft: .topLeading
        case .topCenter: .top
        case .topRight: .topTrailing
        }
    }

    var textAlignment: TextAlignment {
        switch self {
        case .topLeft: .leading
        case .topCenter: .center
        case .topRight: .trailing
        }
    }

    var transition: AnyTransition {
        let edge: Edge
        switch self {
        case .topLeft: edge = .leading
        case .topCenter: edge = .top
        case .topRight: edge = .trailing
        }
        return .move(edge: edge).combined(with: .opacity)
    }
}
