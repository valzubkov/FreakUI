# FreakUI

FreakUI is a dependency-free, multi-platform SwiftUI design framework from The Freak Company. It provides opinionated components, theme tokens, data presentation, charts, navigation styling, and interaction patterns for iOS and macOS applications.

The package is currently preparing its `0.5.0-beta` open-source release. Its API is intentionally evolving before `1.0.0`.

## Requirements

- Swift 6.2+
- Xcode with the Swift 6.2 toolchain
- iOS 17+
- macOS 14+

## Installation

In Xcode, open **File → Add Package Dependencies** and enter:

```text
https://github.com/valzubkov/FreakUI.git
```

For the beta release, select the exact `0.5.0-beta` version when it becomes available.

From another Swift package:

```swift
dependencies: [
    .package(
        url: "https://github.com/valzubkov/FreakUI.git",
        exact: "0.5.0-beta"
    )
]
```

Then add `FreakUI` to the target that uses it:

```swift
.target(
    name: "YourApp",
    dependencies: ["FreakUI"]
)
```

## Configure a theme

A minimal theme defines spacing, radius, and the Light and Dark Mode accent colors. Typography and every other semantic color use FreakUI defaults until overridden.

```swift
import FreakUI
import SwiftUI

struct AppTheme: FTheme {
    let spacingScale: FSpacingScale = .medium
    let radiusScale: FRadiusScale = .medium

    let lightPrimaryAccent = "#1E506C"
    let darkPrimaryAccent = "#1FAEFF"
}

@main
struct YourApp: App {
    init() {
        FThemeManager.shared.configure(with: AppTheme())
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
```

Theme colors accept opaque `#RGB` and `#RRGGBB` strings. Invalid values fall back individually and produce a debug diagnostic.

## First use

```swift
import FreakUI
import SwiftUI

struct ContentView: View {
    var body: some View {
        FSection(
            heading: .titleAndSubtitle(
                title: "Today",
                subtitle: "Your current progress"
            )
        ) {
            FContainer(appearance: .elevated) {
                FDataLabel(
                    value: .double(2_450, format: .compact),
                    label: .string("kcal"),
                    icon: "flame.fill"
                )
            }
        }
        .padding(.paddingStandard)
    }
}
```

FreakUI uses one seven-step `FComponentSize` scale for component hierarchy and strict `FHorizontalSizingMode` / `FVerticalSizingMode` values for layout. Surface-owning components share `FSurfaceAppearance`, while action and navigation behavior share `FInteraction`.

## Documentation

- [Complete documentation](https://freakui.com/docs) — guides, component examples, and richer usage patterns
- Xcode Quick Help — concise API purpose, options, and parameter guidance at the call site
- [GitHub Releases](https://github.com/valzubkov/FreakUI/releases) — release notes corresponding to the website changelog

The website is the canonical human-readable changelog. This repository intentionally does not duplicate it in a `CHANGELOG.md`.

## License and brand

Source code is available under the [MIT License](LICENSE). The FreakUI and The Freak Company names and logos are covered separately by [BRAND.md](BRAND.md).
