---
name: apple-hig-layout
description: >-
  Apple Human Interface Guidelines (HIG) Layout principles and platform rules
  for designing or auditing UI structure, visual hierarchy, grouping,
  progressive disclosure, content-vs-chrome separation, safe areas, layout
  guides, size classes, Dynamic Type reflow, RTL adaptation, and platform layout
  specs (iOS, iPadOS, macOS, tvOS, visionOS, watchOS). Use when designing
  screens, wireframes, responsive/adaptive layouts, Apple-native apps, or
  auditing layout structure and spacing. Pair with `apple-liquid-glass` for
  surface materials, typography, and component chrome styling.
---

# Apple HIG Layout

Structural layout reference sourced directly from Apple's Human Interface
Guidelines (`developer.apple.com/design/human-interface-guidelines/layout`,
verified against Apple DocC data updated 2026-09-09). Use this skill to design
new screen layouts, structure responsive/adaptive UI, or audit an existing
layout for Apple-native clarity and adaptability.

**Scope split:** this skill governs **spatial structure and adaptability**
(hierarchy, grouping, safe areas, size classes, reflow, platform geometry).
For materials, Liquid Glass refraction, type scales, colors, and component
chrome styling, pair with `apple-liquid-glass`.

## When to read references

- Target platform is **iOS/iPadOS multitasking, macOS, tvOS, visionOS, or
  watchOS** → read [`references/platforms.md`](references/platforms.md) for
  platform constraints, tvOS safe-area/grid tables, visionOS spacing/window
  rules, and watchOS control limits.
- Implementing in **SwiftUI, UIKit, AppKit, or Web CSS** → read
  [`references/implementation.md`](references/implementation.md) for Apple API
  names and Web CSS structural equivalents.

## Workflow

Follow this order when designing a screen or auditing an existing layout:

1. **Establish visual hierarchy** — assign reading priority (top-to-bottom,
   leading-to-trailing), align peers, indent subordinates, group related items,
   and defer secondary choices via progressive disclosure.
2. **Separate content from controls** — extend content and scrollable canvases
   full-bleed to window/screen edges; float controls on top using scroll edge
   effects and background extension effects where needed.
3. **Design for adaptability** — map the layout across size classes (or
   container dimensions on Web), respect safe areas and layout guides, plan
   Dynamic Type reflow, verify RTL mirroring, and ensure full-bleed background
   artwork scales without distortion.
4. **Apply platform constraints** — load
   [`references/platforms.md`](references/platforms.md) and apply every rule
   for the target platform(s).
5. **Run the Layout Audit** — verify every item in [Before you call it
   done](#before-you-call-it-done) before presenting the design or code.

## 1. Visual hierarchy

- **Order by importance in reading order.** Place primary content near the top
  and leading edge. Use logical leading/trailing positioning and standard system
  components so right-to-left (RTL) languages mirror automatically.
- **Align peers; indent subordinates.** Users read aligned items as siblings and
  indented items as children of the item above. Maintain clean vertical scan
  lines so eyes track content effortlessly while scrolling.
- **Group related items explicitly.** Separate related clusters from unrelated
  ones using negative space, container shapes, or separator lines.
- **Apply progressive disclosure.** Keep initial views focused on primary tasks.
  Move secondary options and dense details into disclosure controls, menus,
  nested views, or horizontal/vertical scrollable sections (especially for media
  browsing).

## 2. Content vs. controls

- **Keep controls visually distinct from content.** Float chrome (toolbars,
  sidebars, tab bars) on the Liquid Glass / functional layer above the content
  canvas rather than boxing controls behind opaque colored bars.
- **Extend content edge-to-edge.** Full-screen backgrounds, artwork, and
  scrollable content run underneath sidebars, toolbars, and tab bars to the full
  screen or window bounds.
- **Use scroll edge effects over solid bar backgrounds.** Apply one scroll edge
  effect per scroll view behind floating bars (prefer the system automatic
  style); in split views, keep scroll edge heights aligned across panes. Only
  apply a scroll edge effect when scrolling content actually passes beneath
  floating chrome.
- **Mirror-blur edges when full-bleed art would be occluded.** If extending a
  hero photo or artwork to the window edge causes a sidebar or inspector to
  cover its focal subject, apply a background extension effect (flip + blur
  mirroring beneath the adjacent chrome) so the canvas feels continuous without
  sacrificing the subject.

## 3. Adaptability

Build every layout to remain familiar across screen sizes, orientations, aspect
ratios, window resizing, multitasking splits, external displays, Display Zoom,
iPhone Mirroring, Dynamic Type, and locale changes.

### Size classes (space, not device)

- **Drive layout from available space, never device idiom or orientation.** In
  iOS/iPadOS, branch on horizontal and vertical size classes (`compact` vs
  `regular`) rather than checking iPhone vs iPad or portrait vs landscape.
  *(On Web, use container/viewport dimensions the same way rather than UA
  sniffing.)*
- **Design for all four combinations:**
  - Compact width × Compact height (e.g., narrow short multitasking window /
    compact landscape)
  - Compact width × Regular height (e.g., portrait phone / Slide Over / narrow
    tall window)
  - Regular width × Compact height (e.g., wide short window / large phone
    landscape)
  - Regular width × Regular height (e.g., full-screen or large iPad window)
- **Preserve functionality and platform idiom across resizes.** Changing size
  classes changes *how much* is visible simultaneously (e.g., switching between a
  tab bar and a sidebar, or surfacing actions out of an overflow menu), never
  which features exist or which platform the app belongs to.

### Guides and safe areas

- **Use system layout guides** for standard margins and optimal text reading
  width; define custom layout guides when coordinating non-standard regions.
- **Keep interactive controls and essential content inside the safe area** so
  hardware features (Dynamic Island, camera housing, rounded corners, home
  indicator) and system chrome (status bars, toolbars, tab bars) never clip or
  obstruct them. Background canvases still bleed outside the safe area.

### Dynamic Type, localization, and artwork

- **Reflow for larger text sizes.** Assume text scales up significantly via
  Dynamic Type (or browser zoom):
  - Stack horizontally adjacent views vertically when width tightens.
  - Let rows, cards, and containers grow in height so text wraps instead of
    clipping or overlapping.
  - Allow single-line labels to expand to multiple lines at accessibility sizes.
- **Scale background artwork cleanly.** Never stretch or distort aspect ratios,
  and avoid letterboxing/pillarboxing. Scale artwork to fill the viewport and
  author wide/tall bleed margins when windows can become extreme aspect ratios.
- **Test extremes first.** Preview the largest and smallest layouts first across
  size classes, localizations (including RTL and verbose languages), and maximum
  Dynamic Type sizes (e.g., Xcode Device Hub, iPad resizing, iPhone Mirroring).

## Before you call it done

Verify every applicable item against the layout spec or implementation:

- [ ] **Hierarchy**: Primary content sits at top-leading; alignment groups peers
      and indentation marks hierarchy; secondary actions use progressive
      disclosure.
- [ ] **Full-bleed & chrome separation**: Scrollable content and full-screen
      backgrounds extend beneath floating bars/sidebars; controls rely on scroll
      edge effects (not solid background strips) and background extension
      effects where hero art meets a sidebar/inspector.
- [ ] **Safe areas & guides**: Zero critical text or interactive controls touch
      Dynamic Island, camera housing, rounded corners, overscan edges, or system
      bars; readable text widths use layout guides/margins.
- [ ] **Space-driven adaptability**: Layout adapts to all relevant size-class
      combinations (or container widths/heights) without dropping features or
      branching on device type/orientation.
- [ ] **Dynamic Type & RTL**: Text growth wraps cleanly and converts horizontal
      pairs to vertical stacks when constrained; leading/trailing layout mirrors
      cleanly in RTL.
- [ ] **Artwork & extreme states**: Background imagery fills extreme aspect
      ratios without distortion or letterbox bars; smallest and largest viewport
      extremes are verified.
- [ ] **Platform specifics**: Every rule for the target platform in
      [`references/platforms.md`](references/platforms.md) is satisfied.

## Provenance and honest gaps

Sourced from Apple HIG `Layout` (2026-09-09 update), `Scroll views`, and
`Spatial layout` DocC pages.

Do not invent Apple specifications where Apple publishes none:
- Apple HIG Layout defines **no universal pixel/point spacing scale** (e.g., no
  mandated 4pt/8pt grid in the Layout spec) and **no fixed pixel breakpoints**
  for size classes — always defer to system layout guides, margins, and runtime
  size-class traits.
- Specific numeric layout metrics published in HIG Layout are limited to **tvOS
  safe-area insets (60pt / 80pt) and 2–9 column grid dimensions**, **visionOS
  60pt control center-to-center spacing**, and **watchOS side-by-side button
  counts (max 2 text / 3 glyph)** (see
  [`references/platforms.md`](references/platforms.md)).
