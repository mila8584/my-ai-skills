# Material Design 3 Canonical Layouts — Implementation Mapping

Official Jetpack Compose Material 3 Adaptive APIs alongside practical Web CSS
translations for applying M3 canonical layout mechanics across platforms.

## 1. Jetpack Compose (Android — Material 3 Adaptive)

### Dependencies (`build.gradle.kts`)

```kotlin
dependencies {
    // WindowSizeClass, Posture, currentWindowAdaptiveInfo()
    implementation("androidx.compose.material3.adaptive:adaptive")

    // ListDetailPaneScaffold, SupportingPaneScaffold, PaneExpansion
    implementation("androidx.compose.material3.adaptive:adaptive-layout")

    // NavigableListDetailPaneScaffold, NavigableSupportingPaneScaffold
    implementation("androidx.compose.material3.adaptive:adaptive-navigation")

    // Adaptive NavigationSuiteScaffold (bar <-> rail <-> drawer)
    implementation("androidx.compose.material3:material3-adaptive-navigation-suite")
}
```

### API mapping

| M3 Concept | Compose M3 Adaptive API |
| :--- | :--- |
| Window size class & hinge posture | `currentWindowAdaptiveInfo()` (`windowSizeClass`, `windowPosture`) |
| Adaptive top-level navigation | `NavigationSuiteScaffold` with `NavigationSuiteItem` (auto-switches Navigation Bar ↔ Rail ↔ Drawer) |
| List-Detail layout | `NavigableListDetailPaneScaffold` (preferred; includes navigation & predictive back) or `ListDetailPaneScaffold` |
| List-Detail pane roles | `ListDetailPaneScaffoldRole.List`, `.Detail`, `.Extra` via `rememberListDetailPaneScaffoldNavigator<T>()` |
| Supporting Pane layout | `NavigableSupportingPaneScaffold` (preferred) or `SupportingPaneScaffold` |
| Supporting Pane roles | `SupportingPaneScaffoldRole.Main`, `.Supporting`, `.Extra` via `rememberSupportingPaneScaffoldNavigator<T>()` |
| Feed layout | `LazyVerticalGrid(columns = GridCells.Adaptive(minSize = ...))` or `LazyVerticalStaggeredGrid` with `GridItemSpan` for featured cards |
| Pane resizing & drag handle | `rememberPaneExpansionState(...)` + `PaneExpansionAnchor` (`OffsetFromStart`, `Proportion`, `OffsetFromEnd`) + `VerticalDragHandle` / `paneExpansionDragHandle` |
| Hinge / fold avoidance | Handled automatically by `calculatePaneScaffoldDirective(currentWindowAdaptiveInfo())` |

### Minimal Compose scaffold pattern (List-Detail)

```kotlin
val navigator = rememberListDetailPaneScaffoldNavigator<ItemId>()

NavigableListDetailPaneScaffold(
    navigator = navigator,
    listPane = {
        AnimatedPane {
            ItemList(
                selectedId = navigator.currentDestination?.contentKey,
                onSelect = { id ->
                    navigator.navigateTo(ListDetailPaneScaffoldRole.Detail, id)
                }
            )
        }
    },
    detailPane = {
        AnimatedPane {
            navigator.currentDestination?.contentKey?.let { id ->
                ItemDetail(itemId = id)
            }
        }
    },
)
```

## 2. Web CSS / HTML Adaptation

> Note: M3 specifies dimensions in Android `dp`. The Web CSS patterns below are
> practical translations using `1dp = 1px` (`rem`-scaled at 16px root) and CSS
> logical properties so RTL languages mirror cleanly.

### Breakpoint & token mapping

```css
:root {
  --m3-margin: 16px;
  --m3-pane-spacer: 24px;
  --m3-fixed-pane: 360px;
}

/* Medium: 600–839px */
@media (min-width: 600px) {
  :root { --m3-margin: 24px; }
}

/* Large & Extra-large: >=1200px */
@media (min-width: 1200px) {
  :root { --m3-fixed-pane: 412px; }
}
```

### Structural CSS patterns

| M3 Pattern | Web CSS Structure |
| :--- | :--- |
| **Adaptive Navigation Shell** | Compact (`<600px`): fixed bottom nav bar (`grid-template-rows: 1fr auto`). Medium+ (`>=600px`): leading nav rail (`grid-template-columns: 80px 1fr`). Large+ (`>=1200px`): expanded rail / persistent drawer (`grid-template-columns: 256px 1fr`). |
| **List-Detail** | Compact/Medium (`<840px`): single visible pane toggled by route/state (`detail` stays active on shrink; Back returns to `list`). Expanded+ (`>=840px`): `display: grid; grid-template-columns: var(--m3-fixed-pane) minmax(0, 1fr); gap: var(--m3-pane-spacer); padding-inline: var(--m3-margin);` (or `1fr 1fr` for 50/50 split). |
| **Feed** | `display: grid; gap: 16px; padding-inline: var(--m3-margin); grid-template-columns: 1fr;` on Compact, upgrading to `repeat(auto-fill, minmax(min(100%, 280px), 1fr))` on Medium+; featured cards use `grid-column: span 2` at `>=600px`. |
| **Supporting Pane** | Compact/Medium (`<840px`): focus pane full width + supporting pane rendered as bottom sheet (`<dialog>` / collapsible drawer) or lower stack. Expanded+ (`>=840px`): `display: grid; grid-template-columns: minmax(0, 1fr) var(--m3-fixed-pane); gap: var(--m3-pane-spacer);` (flip column order for leading placement). |
| **Compact Height (`<480px`)** | `@media (max-height: 479px)` collapses sticky headers to compact single-row height and moves primary actions inline to protect vertical viewport space. |
| **Accessible Drag Handle** | Render a focusable `<button role="separator" aria-orientation="vertical" aria-valuenow="...">` inside the `24px` spacer supporting pointer drag, click/double-click snap toggle (`360px` / `412px` / collapsed), and ArrowLeft/ArrowRight keyboard resizing. |
| **RTL & Container-First Safety** | Use CSS logical properties (`padding-inline`, `margin-inline-start`, `inset-inline-start`) and `@container (min-width: ...)` inside embedded components so panes reflow cleanly when resized by a drag handle. |
