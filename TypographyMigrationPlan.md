# FreakUI Typography Migration Plan

## Objective

Replace the current static system-font constants with a consistent, weight-aware typography API that can resolve either system fonts or custom fonts supplied and registered by a client app.

The package migration must finish with every FreakUI call site using the new API and with the existing system-font appearance preserved. Client apps will be migrated only after this package is complete and pushed to the private remote.

## Decisions

- This is a breaking migration. Remove the old token names and do not ship deprecated aliases.
- Use one ten-step suffix ladder for every typography role: `3XS`, `2XS`, `XS`, `S`, `M`, `L`, `XL`, `2XL`, `3XL`, and `4XL`.
- Keep typography roles: title, subtitle, body, label, caption, number, and icon.
- Make weight a separate input: regular, medium, semibold, or bold.
- Keep text and number font families independently configurable.
- Keep icons on the system/SF Symbols path; a custom text font must not replace SF Symbols.
- Default to the current system font behavior when a client does not configure typography.
- FreakUI owns token recipes, resolution, validation, and component usage.
- The client app owns custom font files, target membership, licensing, bundle resources, registration, and PostScript face names.
- FreakUI must not bundle font files, search `Bundle.main` for font filenames, or register client resources.
- Preserve fixed point sizes in this migration. Dynamic Type policy is a separate change.
- Assume the theme is configured once during app startup. Live runtime font-family switching is out of scope.

## Target public API

The exact declarations can follow the package's naming and access-control style, but the public contract should have this shape:

```swift
public enum FreakFontWeight: Sendable {
    case regular
    case medium
    case semibold
    case bold
}

public struct FreakFontFaces: Sendable, Equatable {
    public let regular: String
    public let medium: String
    public let semibold: String
    public let bold: String

    public init(
        regular: String,
        medium: String,
        semibold: String,
        bold: String
    ) {
        self.regular = regular
        self.medium = medium
        self.semibold = semibold
        self.bold = bold
    }
}

public enum FreakTextFontFamily: Sendable, Equatable {
    case system
    case custom(FreakFontFaces)
}

public enum FreakNumberFontFamily: Sendable, Equatable {
    case systemMonospaced
    case custom(FreakFontFaces)
}

public struct FreakTypography: Sendable, Equatable {
    public let textFamily: FreakTextFontFamily
    public let numberFamily: FreakNumberFontFamily

    public init(
        textFamily: FreakTextFontFamily,
        numberFamily: FreakNumberFontFamily
    ) {
        self.textFamily = textFamily
        self.numberFamily = numberFamily
    }

    public static let system = FreakTypography(
        textFamily: .system,
        numberFamily: .systemMonospaced
    )
}
```

Extend the theme contract:

```swift
public protocol FreakUITheme {
    var typography: FreakTypography { get }

    // Existing spacing, radius, and color requirements remain unchanged.
}

public extension FreakUITheme {
    var typography: FreakTypography { .system }
}
```

The protocol default is the permanent system-font default, not a migration alias. It keeps FreakUI usable without custom resources and lets a client opt into custom fonts explicitly.

Expose the configured value through `ThemeManager`:

```swift
public var typography: FreakTypography {
    currentTheme?.typography ?? .system
}
```

All public types and initializers required by a binary-framework client must remain public in the distributed module interface.

## One resolver

The tokens still declare their role, point size, default weight, and system design. "One resolver" means those token declarations all delegate the system-versus-custom decision to one implementation instead of each token repeating that logic.

Example token:

```swift
public extension Font {
    static func numberM(
        weight: FreakFontWeight = .semibold
    ) -> Font {
        FreakFontResolver.swiftUIFont(
            family: .number,
            pointSize: 16,
            weight: weight,
            systemDesign: .monospaced
        )
    }
}
```

The resolver should provide parallel outputs from the same recipe:

```swift
enum FreakFontResolver {
    static func swiftUIFont(...) -> SwiftUI.Font

    #if os(iOS)
    static func uiFont(...) -> UIKit.UIFont
    #endif
}
```

Resolution rules:

1. Read `ThemeManager.shared.typography` at the time the token is requested.
2. For a text role, select `textFamily`; for a number role, select `numberFamily`.
3. For a system family, create the existing `Font.system(size:weight:design:)` recipe.
4. For a custom family, select the PostScript face matching the requested weight and create `Font.custom(face, fixedSize: pointSize)`.
5. On iOS, use the same face selection for `UIFont(name:size:)` so UIKit navigation bars match SwiftUI text.
6. Icon recipes bypass custom text and number families and remain system fonts.
7. Validate configured custom face names once during theme configuration. In debug, surface invalid or unregistered names clearly; in release, fall back to the equivalent system recipe rather than crashing.

Because the selected family is runtime theme state, the new token implementations must be computed functions or computed properties. They cannot remain `static let` values initialized once.

## File organization

Create a focused typography folder under `Sources/FreakUI/Styles`:

```text
Styles/
  Typography/
    FreakFontWeight.swift
    FreakFontFaces.swift
    FreakTypography.swift
    FreakFontResolver.swift
    Fonts.swift
```

`Fonts.swift` declares the readable public tokens. The resolver is the only place that knows how to construct system/custom `Font` and native platform fonts. `ThemeManager.swift` stores and validates the selected typography but does not construct every individual token.

## Size scale

Every role exposes the same suffix set. These are the proposed initial point sizes:

| Role | `3XS` | `2XS` | `XS` | `S` | `M` | `L` | `XL` | `2XL` | `3XL` | `4XL` |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Title | 13 | 14 | 15 | 17 | 18 | 20 | 24 | 32 | 40 | 48 |
| Subtitle | 8 | 10 | 11 | 12 | 15 | 17 | 20 | 24 | 28 | 32 |
| Body | 8 | 10 | 11 | 12 | 14 | 15 | 17 | 20 | 24 | 28 |
| Label | 8 | 9 | 10 | 11 | 13 | 15 | 17 | 19 | 22 | 26 |
| Caption | 8 | 9 | 10 | 11 | 12 | 14 | 16 | 18 | 20 | 24 |
| Number | 10 | 11 | 12 | 14 | 16 | 20 | 24 | 28 | 30 | 32 |
| Icon | 12 | 14 | 16 | 20 | 24 | 28 | 35 | 40 | 48 | 64 |

The outer edge of the former scale moves outward: the prior smallest planned values become `3XS`, and the former largest values map to the appropriate `4XL` endpoint. The new intermediate sizes make the scale practical for composition, notably `titleXL` 24 pt, `title2XL` 32 pt, `title3XL` 40 pt, and `title4XL` 48 pt. Legacy-mapped values are fixed by the mapping below; newly introduced sizes can be tuned before implementation without changing a migrated component.

System design defaults:

- Number tokens retain the system monospaced design when `numberFamily` is `.systemMonospaced`.
- All text-role tokens use the default system design.
- A custom family uses its supplied face; system design variants such as rounded do not apply to it.
- Icon tokens remain system-based.

## Exact legacy mapping

Use explicit weights while migrating package components so every old recipe remains visually identical under `.system` typography.

| Removed token | Replacement | Existing recipe to preserve |
| --- | --- | --- |
| `titleXXL` | `title4XL(weight: .semibold)` | 48 pt, semibold |
| `titleXL` | `titleXL(weight: .bold)` | 24 pt, bold |
| `titleLG` | `titleL(weight: .bold)` | 20 pt, bold |
| `titleMD` | `titleM(weight: .semibold)` | 18 pt, semibold |
| `titleSM` | `titleS(weight: .semibold)` | 17 pt, semibold |
| `titleXS` | `titleXS(weight: .bold)` | 15 pt, bold |
| `subtitleLG` | `subtitleL(weight: .semibold)` | 17 pt, semibold |
| `subtitleMD` | `subtitleM(weight: .medium)` | 15 pt, medium |
| `subtitleSM` | `subtitleS(weight: .regular)` | 12 pt, regular |
| `numberXXL` | `number4XL(weight: .semibold)` | 32 pt, semibold, monospaced |
| `numberXL` | `number2XL(weight: .semibold)` | 28 pt, semibold, monospaced |
| `numberLG` | `numberXL(weight: .semibold)` | 24 pt, semibold, monospaced |
| `numberMD` | `numberM(weight: .semibold)` | 16 pt, semibold, monospaced |
| `numberSM` | `numberS(weight: .semibold)` | 14 pt, semibold, monospaced |
| `numberXS` | `numberXS(weight: .bold)` | 12 pt, bold, monospaced |
| `numberXXS` | `number3XS(weight: .semibold)` | 10 pt, semibold, monospaced |
| `captionXL` | `captionXL(weight: .semibold)` | 16 pt, semibold |
| `captionLG` | `captionL(weight: .semibold)` | 14 pt, semibold |
| `captionMD` | `captionM(weight: .semibold)` | 12 pt, semibold |
| `captionSM` | `captionXS(weight: .semibold)` | 10 pt, semibold |
| `labelLG` | `labelL(weight: .medium)` | 15 pt, medium |
| `labelMD` | `labelM(weight: .regular)` | 13 pt, regular |
| `labelSM` | `labelS(weight: .regular)` | 11 pt, regular |
| `bodyXXL` | `bodyXL(weight: .regular)` | 17 pt, regular |
| `bodyXL` | `bodyL(weight: .medium)` | 15 pt, medium |
| `bodyLG` | `bodyM(weight: .medium)` | 14 pt, medium |
| `bodyMD` | `bodyM(weight: .regular)` | 14 pt, regular |
| `bodySM` | `bodyS(weight: .regular)` | 12 pt, regular |
| `iconXXL` | `icon4XL(weight: .semibold)` | 64 pt, semibold, system-only |
| `iconXL` | `iconXL(weight: .regular)` | 35 pt, regular, system-only |

The `bodyLG`/`bodyMD` collision is intentional: both are 14 pt, and their distinction belongs in the weight rather than in two misleading size names.

## Implementation phases

### Phase 1: Add the typography model

1. Add the four public weights and their mappings to SwiftUI and UIKit system weights.
2. Add client-supplied face names and separate text/number family types.
3. Add `FreakTypography.system`.
4. Extend `FreakUITheme` and `ThemeManager` with typography.
5. Document that a client must register custom faces before calling `ThemeManager.shared.configure(with:)`.

At the end of this phase, the existing `Fonts.swift` can still be present, but the new configuration types and resolver should be usable.

### Phase 2: Implement and validate the resolver

1. Implement weight-to-face selection once.
2. Implement SwiftUI system, system-monospaced, and custom font construction.
3. Implement the iOS `UIFont` equivalent from the same selected face and recipe.
4. Add one-time validation for all configured custom PostScript names.
5. Add clear diagnostics that distinguish an unregistered face from an invalid theme color.
6. Ensure system fallback preserves the requested point size, weight, and design.

FreakUI does not know the font filenames and must not attempt to register anything from the client's bundle.

### Phase 3: Replace the token declarations

1. Replace static constants in `Styles/Fonts.swift` with the complete ten-size API for every role.
2. Route all text and number functions through the resolver.
3. Route icon functions through a system-only path.
4. Apply role defaults for ergonomic new call sites, but use explicit weights throughout this migration.
5. Delete every old `LG`, `MD`, `SM`, `XXL`, and `XXS` declaration. Do not add compatibility aliases.

### Phase 4: Update navigation typography

Update `Components/FLayouts/FNavigationBar_iOS+EXT.swift` so the custom family applies to native UIKit navigation titles:

- Apply native bar typography during `ThemeManager.configure(with:)`, before the first UIKit bar enters a window.
- Reapply typography through the FreakUI navigation modifier after SwiftUI creates and configures the concrete navigation destination.
- Update the live `UINavigationBar` and its top `UINavigationItem`, because item-specific appearances override the navigation bar appearance.
- Copy the current standard, compact, scroll-edge, and compact-scroll-edge appearances before changing typography so SwiftUI-owned transparency and Liquid Glass materials remain intact.
- Resolve the inline title as 17 pt semibold through the text family.
- Resolve the large title as 34 pt bold through the text family.
- Resolve native navigation and back-button text as 17 pt regular through the text family.
- Put the resulting `UIFont` into `UINavigationBarAppearance.titleTextAttributes[.font]` and `largeTitleTextAttributes[.font]`.
- Keep foreground color in the same attribute dictionaries.
- Ensure every code path that creates/replaces a navigation appearance includes both colors and fonts; a later color-only appearance must not erase typography.
- Apply the same appearance path to parent, child, and sheet navigation containers.
- Leave toolbar SF Symbol icons on the system path.

The current `UIAppearance` behavior applies when navigation bars enter the view hierarchy. The client must configure its theme before constructing the first app view.

Also apply the configured text family to native iOS tab labels:

- Keep `TabView` and `UITabBar` fully native.
- Use a 10 pt medium text-family face for stacked tab items.
- Use a 13 pt medium text-family face for inline and compact-inline tab items.
- Configure normal, selected, disabled, and focused states without overriding their system colors or SF Symbol icons.
- Preserve the system-provided tab bar background and Liquid Glass behavior.
- Keep native macOS window, toolbar, and tab typography system-rendered.

### Phase 5: Migrate every FreakUI call site

Replace old tokens across `Sources/FreakUI` using the exact mapping table. As of July 13, 2026, the package contains roughly 190 old-token references, so this should be treated as a mechanical but reviewed migration.

Also audit the current direct `.font(.system(...))` sites. There are 12 known sites outside `Fonts.swift`:

- Visible text must use a role token or the shared resolver so a custom text family can propagate.
- Fixed-size brand text can use an intentional token/recipe, but the exception must be explicit.
- Dynamic component text may use a small package-internal exact-size resolver API when the ten-size scale cannot express it.
- `Image(systemName:)` and dynamically sized icon code must use the system-only icon path.
- Do not change icon sizes or weights merely to force them onto the nearest scale value.

Pay special attention to reusable components such as `FTitle`, `FDataCell`, tables, buttons, empty states, indicators, toasts, and `PoweredByFreakUI`. A client should not need an extra `.font(...)` modifier to repair a FreakUI component.

### Phase 6: Package cleanup and verification

Run source audits after all call sites are migrated:

```sh
rg '\.(title|subtitle|number|caption|label|body|icon)(XXL|LG|MD|SM|XXS)\b' Sources/FreakUI -g '*.swift'

rg '\.font\(\.system' Sources/FreakUI -g '*.swift'
```

The first search must return no obsolete names. Every result from the second search must be a documented system-only icon or other intentional exception; visible themeable text must not bypass the resolver.

The package owner then verifies:

- FreakUI compiles for iOS and macOS.
- Existing components render identically with `FreakTypography.system`.
- Regular, medium, semibold, and bold select the expected system weights.
- A sample client-registered custom text family propagates through all text roles.
- Number tokens can remain system monospaced while text is custom.
- Invalid/unregistered custom faces produce the intended debug diagnostic and release fallback.
- Inline, large, and sheet navigation titles use the selected text family on iOS.
- SF Symbols remain unchanged.

## Release and client migration order

1. Complete all phases in FreakUI until the package compiles with no old token names.
2. Commit the breaking typography change.
3. Push it to the private FreakUI remote and update the distributed binary framework when appropriate.
4. Update Freak Finances from the remote and migrate it first.
5. Keep Freak Finances on `.system` typography until its entire font audit is complete.
6. Add app-owned Satoshi files, register them, and switch only the text family to Satoshi.
7. Migrate Freak Workouts and Freak Nutrition independently afterward.

## Completion criteria

The FreakUI work is complete when the package contains one font-construction resolver, all public role/size tokens use the new naming, all internal components compile against those tokens, system typography preserves the previous appearance, custom client-registered text faces work without package-owned resources, number and icon families remain independently controlled, and UIKit navigation titles participate in the same theme.
