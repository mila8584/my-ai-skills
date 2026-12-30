# Apple HIG Layout — Implementation Mapping

Official Apple framework APIs referenced by HIG Layout, plus Web CSS structural
equivalents when applying Apple HIG layout discipline to web apps.

## Native Apple Platforms

### SwiftUI

| HIG Concept | SwiftUI API / Mechanism |
| :--- | :--- |
| Size classes | `@Environment(\.horizontalSizeClass)` / `\.verticalSizeClass` (`UserInterfaceSizeClass`) |
| Safe areas | `SafeAreaRegions`, `.ignoresSafeArea(_:edges:)` for full-bleed backgrounds, `.safeAreaInset(edge:)` for floating bars |
| Background extension | `.backgroundExtensionEffect()` (flips + blurs image beneath adjacent sidebar/inspector) |
| Scroll edge effects | Automatic system scroll edge effects on toolbars/bars; custom adjustment via `scrollEdgeEffectStyle` |
| Custom layouts | `Layout` protocol ("Composing custom layouts with SwiftUI") |
| Dynamic Type | `@Environment(\.dynamicTypeSize)`, `ViewThatFits` to switch `HStack` → `VStack` when text grows |
| RTL support | Use `.leading` / `.trailing` alignments and logical padding rather than `.left` / `.right` |
| visionOS adjacent windows | `Scene.defaultWindowPlacement(_:)` |

### UIKit / AppKit / WatchKit / Unity

| HIG Concept | API / Resource |
| :--- | :--- |
| UIKit size-class observation | `UITraitChangeObservable`, `UITraitHorizontalSizeClass`, `UITraitVerticalSizeClass` |
| Layout guides | `UILayoutGuide` (UIKit), `NSLayoutGuide` (AppKit); `readableContentGuide` and `layoutMarginsGuide` |
| Safe areas (UIKit) | `safeAreaLayoutGuide`, `safeAreaInsets` |
| Background extension (UIKit) | `UIBackgroundExtensionView` |
| tvOS auto-column grid | `UICollectionViewFlowLayout` + Focus APIs |
| macOS camera housing safe area | Info.plist `NSPrefersDisplaySafeAreaCompatibilityMode` |
| watchOS wrist-flip autorotation | `WKExtension.isAutorotating` |
| Unity Dynamic Type | Apple Accessibility Unity plug-in (`Apple.Accessibility`) |

## Web / Cross-Platform Adaptation

> Note: The CSS mappings below are practical translations of Apple HIG Layout
> principles for web UIs, not official Apple specifications.

| HIG Principle | Web CSS Structural Equivalent |
| :--- | :--- |
| Reading order & RTL | Logical properties everywhere: `margin-inline-start`, `padding-inline`, `inset-inline-start`, `text-align: start`; never hardcode `left`/`right` for directional layout |
| Size classes (space, not device) | CSS Container Queries (`container-type: inline-size; @container (...)`) + viewport media queries — adapt to container space rather than user-agent sniffing |
| Safe areas (notches, home bar) | `<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">` + `padding: env(safe-area-inset-top) env(safe-area-inset-right) env(safe-area-inset-bottom) env(safe-area-inset-left)` on chrome/interactive containers while backgrounds bleed full-screen |
| Readable layout guide | `max-inline-size: min(65ch, 100% - 2 * var(--page-margin)); margin-inline: auto;` for long-form text |
| Full-bleed content under floating chrome | Let the scroll container span `100dvh`/`100%`; position sticky/fixed header/tab bar above it with top/bottom padding matching bar height + safe-area inset |
| Scroll edge effect | Soft gradient mask / backdrop fade behind floating bars instead of an opaque solid divider strip (pair with `apple-liquid-glass` tokens) |
| Dynamic Type / zoom reflow | Use `rem` (never `px`) for text and media-query breakpoints; allow flex/grid items to wrap (`flex-wrap: wrap` or `grid-template-columns: repeat(auto-fit, minmax(min(100%, 16rem), 1fr))`) and avoid fixed heights (`min-height` instead of `height`) so enlarged text never clips |
| Full-bleed background artwork | `object-fit: cover; object-position: center;` without distorting aspect ratio or letterboxing |
| Progressive disclosure | Native `<details>`/`<summary>`, Popover API (`popover`), or horizontal scroll-snap rails (`scroll-snap-type: x mandatory`) for secondary/media content |
