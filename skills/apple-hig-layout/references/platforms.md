# Apple HIG Layout — Platform Specifications

Platform-specific layout rules and exact numeric metrics published in Apple's
Human Interface Guidelines (`Layout`, `Scroll views`, `Spatial layout`).

## iOS & iPadOS

Apple HIG Layout lists no extra platform exceptions beyond the core rules in
`SKILL.md`, with two operational focus areas:

- **Full size-class coverage:** Because iPad multitasking, Slide Over,
  resizable windows, and iPhone Mirroring on macOS can resize an app freely,
  support all four size-class combinations (`compact`/`regular` × horizontal and
  vertical) without assuming portrait = narrow or landscape = wide.
- **Adaptive navigation:** Transition gracefully between space-saving chrome
  (e.g., tab bar, overflow menu) in compact width and expansive chrome (e.g.,
  sidebar, exposed toolbar actions) in regular width while preserving the full
  feature set and platform idiom.
- **Scroll views:** Show a page control when using page-by-page scrolling. Avoid
  nesting scroll views along the same scroll axis (horizontal inside vertical is
  fine).

## macOS

- **Keep controls and critical information off the bottom edge.** Users
  frequently drag windows partially below the bottom of the display; placing
  essential status or primary actions along the bottom edge makes them
  unreachable.
- **Respect the top camera housing safe area.** Avoid rendering content behind
  the notch/camera housing on displays that have one (see
  `NSPrefersDisplaySafeAreaCompatibilityMode` when needed).
- **Split views & panels:** Each split-view pane can have its own scroll edge
  effect — align their heights across panes. In compact utility panels, small or
  mini scroll bars are acceptable when all controls in that panel share the same
  size.

## tvOS

### Safe area & focus padding

- **Safe area insets:** Inset primary content **60 pt** from top and bottom
  edges and **80 pt** from left and right edges to survive TV overscan and
  display settings.
- **Focus expansion padding:** Focused items scale up under UIKit focus APIs;
  leave enough spacing between unfocused items so scaled focus frames never
  overlap neighboring items or essential text.

### Grid specifications (2 to 9 columns)

Apple HIG publishes exact unfocused content widths and spacing for tvOS grids
(1920 × 1080 pt canvas minus 80 pt left/right safe area = 1760 pt usable
width):

| Columns | Unfocused content width | Horizontal spacing | Minimum vertical spacing |
| :--- | :--- | :--- | :--- |
| 2-column | 860 pt | 40 pt | 100 pt |
| 3-column | 560 pt | 40 pt | 100 pt |
| 4-column | 410 pt | 40 pt | 100 pt |
| 5-column | 320 pt | 40 pt | 100 pt |
| 6-column | 260 pt | 40 pt | 100 pt |
| 7-column | 217 pt | 40 pt | 100 pt |
| 8-column | 184 pt | 40 pt | 100 pt |
| 9-column | 160 pt | 40 pt | 100 pt |

### Grid hygiene

- **Consistent spacing:** Keep horizontal and vertical gaps uniform so rows and
  columns remain scannable as a grid.
- **Titled rows:** Add vertical breathing room both above the row title (from
  the previous unfocused row) and below the title (before the unfocused items).
- **Symmetrical peeking:** When content extends horizontally offscreen, expose
  equal widths of partially hidden items on both sides to frame the fully
  visible center items.

## visionOS

### Windows, volumes, and ornaments

- **Support resizing by default.** Let users resize windows and volumes freely;
  at very large sizes, keep content horizontally centered for comfortable
  viewing and reach.
- **Use min/max bounds for ergonomics, never to block resizing.** Apply minimum
  and maximum sizes to windows, volumes, and ornaments to prevent overlap at
  small sizes or unwieldy spans at huge sizes (e.g., capping a custom navigation
  ornament width while keeping the browser window resizable).
- **Use 3D content sparingly inside 2D windows.** Reserve inline 3D for
  meaningful moments alongside 2D content, and inset it inside the window so it
  never collides with controls or clips unpredictably past window edges. Move
  large or primarily 3D experiences into a bounded **volume** or **immersive
  space**.
- **Put supplemental content in an adjacent window, not an ornament.** Ornaments
  are for app-specific interactive controls (toolbars, playback controls). Open
  supplemental views in an adjacent window using `defaultWindowPlacement(_:)`.

### Spacing, field of view, and spatial comfort

- **Control spacing:** Keep interactive control centers at least **60 pt** apart
  so eye-tracking selection is unambiguous and hover effects do not obscure
  adjacent content.
- **Scroll indicator clearance:** The visionOS scroll indicator is slightly
  thicker than on iOS; widen tight content margins if needed so it never clips
  content.
- **Look to Scroll:** Enable Look to Scroll on primary reading/browsing views
  (make scroll areas full window width or height, remove custom scroll-position
  parallax/animations, apply consistently across similar views). Keep standard
  gestures (without Look to Scroll) for dense control-heavy or secondary views.
- **Spatial comfort (from HIG Spatial layout):**
  - Center important content inside the user's natural field of view; avoid
    head-locking content (let users recenter with the Digital Crown).
  - Avoid adding z-depth to body text (floating text hurts legibility and causes
    eye strain).
  - Remember visionOS points are **angular** (dynamic scale maintains apparent
    size across depth); use fixed scale only when matching real-world physical
    dimensions.
  - Limit simultaneous windows and align floor-standing immersive content to a
    flat horizontal floor plane.

## watchOS

- **Side-by-side control limit:** Place at most **3 glyph buttons** or **2
  short-label text buttons** in a single horizontal row. Prefer full-width
  stacked text buttons; only put two text buttons side by side when labels are
  short and the screen does not scroll.
- **Vertical scrolling & paged tabs:** Prefer vertical scrolling driven by the
  Digital Crown. Use vertical tab views for full-screen page-by-page navigation
  and keep each page within a single screen height when possible for
  glanceability.
- **Wrist-flip autorotation:** Enable autorotation (`WKExtension.isAutorotating`)
  on views meant to be shown to another person or scanner (e.g., photos, QR
  codes, boarding passes) instead of letting the screen sleep on wrist flip.
