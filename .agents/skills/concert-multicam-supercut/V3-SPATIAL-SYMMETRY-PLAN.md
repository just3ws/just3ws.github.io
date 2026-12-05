# Concert Multicam Supercut: v3 Spatial Symmetry Plan

Target baseline: `v2` (`angine-de-poitrine-zouz-salt-shed-2026-11-30-unified-show-v2.mp4`, locked after v2 A/B sign-off).
Output convention: Preserve `v1` and `v2` untouched in Google Drive; write all `v3` artifacts with `-v3` suffixes (`-v3-ab-preview-r1.mp4`, `-v3.mp4`).

---

## 1. Core Thesis: The Room as a Coordinate System

In `v1` and `v2`, multi-camera tiles are assigned by editorial priority (longest/primary camera in `L` or `TL`, secondary cameras filling `R`, `TR`, `BL`, `BR` in priority order).

In `v3`, the screen becomes a **time-locked spatial reconstruction of The Salt Shed** anchored on a single stationary physical origin:

- **Fixed Center Pillar `(x = 0.0)`**: Mike Hall's stationary dead-center floor position from pre-show lights-down (`19:23 CST`) through zouz, the entire Angine de Poitrine set, and the departing crowd clip (`22:14 CST`), corroborated by the fan footage where Mike is visible on camera.
- **Center Symmetry Axis**: The vertical centerline of the 1080p frame (`x = 960px`) represents the room's acoustic and visual axis of symmetry (stage lights centered, PA stereo image centered, Mike centered). In `2x2` quad grids, the monochrome Lissajous + radial FFT ring from `v2` sits directly on this center crosshair `(960, 540)`.

---

## 2. Camera Coordinate Schema (`supercut_spatial_v3.yml`)

Every unique camera operator in the Night 2 archive is mapped to physical room coordinates relative to Mike's center axis looking toward the stage:

```yaml
venue:
  name: "The Salt Shed (Chicago, IL)"
  date: "2026-11-30"
  stage_left_performer: "Khn"   # House-left side of stage (verify on contact sheet)
  stage_right_performer: "Klek" # House-right side of stage (verify on contact sheet)
  center_anchor:
    label: "Mike Hall (Fixed Center Pillar)"
    house_x: 0.0
    depth_y: 0.50
    elevation: "floor"
    evidence:
      - "Pre-Show Stage (19:23 CST)"
      - "Pre-Show Crowd (19:34 CST)"
      - "Departing Crowd (22:14 CST)"
      - "Where's Mike? Crowd Frame (extracted from top-down panoramic audience sweep; clip ID to confirm during calibration)"

cameras:
  - channel: "bk rokkit"
    video_ids: [ecrsRaqhkXQ, 7Bk-6LyaliU, 8j41YW57Z7o, SrOCULQs1hs, 2k10q3jo7MA, S5ir4QqAwbo, afASYvBms0o]
    house_x: null        # -1.0 (far house-left) to +1.0 (far house-right), 0.0 = center axis
    depth_y: null        #  0.0 (front rail) to 1.0 (rear floor / FOH / balcony back)
    elevation: null      # "floor" | "elevated" | "balcony"
    sees_mike: false
    sees_cameras: []     # Other channel names whose phone screens or silhouettes appear in frame
    adjacent_to: []      # Channels standing directly left/right of this operator
    notes: ""
```

### Operator Inventory to Calibrate (11 Fan Operators + Center Anchor)

All multi-cam moments in Night 2 come from just 11 fan camera operators:

| # | Channel | Video ID(s) | Active Songs | Multi-Cam Pairings |
|---|---|---|---|---|
| 0 | **Mike Hall** (Anchor) | Pre/Post stills & clip | Bookends | Fixed origin `(house_x: 0.0, elevation: floor)` |
| 1 | `bk rokkit` | `ecrsRaqhkXQ`, `7Bk-6LyaliU`, `8j41YW57Z7o`, `SrOCULQs1hs`, `2k10q3jo7MA`, `S5ir4QqAwbo`, `afASYvBms0o` | Full Angine set | Paired with every other operator |
| 2 | `The Meeker` | `mEpnyVjZMUg`, `9v0HH7gVtSo`, `ZcFAxR0bV_4`, `YLFwYarZUaU` | zouz, Angor, Yor Zarad | `bk rokkit` (2-cam) |
| 3 | `Scott Brinkman` | `QxwpdWq8uWc` | Mata Zyklek, Ababa Hotel | `bk rokkit` (2-cam) |
| 4 | `Mark Martinelli` | `Tfq0q6DLxKI` | Sarniezz | `bk rokkit`, `elen`, `Tim Scott` (2/3/4-cam) |
| 5 | `elen` | `WCjw6MKPmCg` | Sarniezz | `bk rokkit`, `Mark Martinelli`, `Tim Scott`, `Midwest Lawn Dude` (2/3/4-cam) |
| 6 | `Tim Scott` | `lDxyMd942cc` | Sarniezz | `bk rokkit`, `Mark Martinelli`, `elen`, `Midwest Lawn Dude` (2/3/4-cam) |
| 7 | `Midwest Lawn Dude` | `v5YybAkDXCc` | Sarniezz | `bk rokkit`, `elen`, `Tim Scott` (4-cam) |
| 8 | `Ken Braxton` | `QrPxT7tdZRo` | Fabienk | `bk rokkit`, `Retro Top 40 Radio` (2/3-cam) |
| 9 | `Retro Top 40 Radio` | `aZxorsRujJg` | Fabienk | `bk rokkit`, `Ken Braxton` (2/3-cam) |
| 10 | `roma` | `2W1I-IrQrNQ` | Sherpa | `bk rokkit`, `Tex Dixigas` (2/3-cam) |
| 11 | `Tex Dixigas` | `qZRih9bds7o` | Sherpa | `bk rokkit`, `roma` (3-cam) |

---

## 3. Spatial Grid-Assignment Algorithm

Replace priority-based tile ordering with deterministic room-geometry sorting:

1. **1-Cam (`1920x1080`)**: Full-frame, unchanged.
2. **2-Cam (`L | R`)**:
   - Sort strictly by ascending `house_x`: left-most perspective goes to `L`, right-most perspective goes to `R`.
   - Tie-breaker (`|dx| < 0.15`, e.g., stacked front-to-back along the same sightline): wider/further-back room view on `L`, tighter/closer rail view on `R`.
3. **3-Cam (`L | TR / BR`)**:
   - **Rule A (Horizontal + Depth Split)**: If one camera is clearly further left than the other two, place it in `L`; between the remaining two on the right, place the higher-elevation or further-back camera in `TR` and the closer/lower camera in `BR`.
   - **Rule B (Optional Symmetric Triptych)**: If the three cameras cleanly bracket Left, Center, and Right (such as *Fabienk* or *Sherpa*), test a symmetric `TL | TR` (upper rail/side angles) over a centered wide `B` (or 3-column `L | C | R` split for vertical phone clips) in the v3 A/B preview.
4. **4-Cam (`TL | TR / BL | BR`)**:
   - **Step 1 (Left vs Right)**: Sort the 4 active cameras by `house_x`. The two further house-left cameras take the left column (`TL`, `BL`); the two further house-right cameras take the right column (`TR`, `BR`).
   - **Step 2 (Top vs Bottom)**: Within each column, sort by elevation first (`balcony > elevated > floor`), then by descending `depth_y` (further back / wider room view on top row `TL`/`TR`, closer / rail view on bottom row `BL`/`BR`).
   - **Spatial Result**:
     - Left half of screen = House-Left perspective
     - Right half of screen = House-Right perspective
     - Top row = Higher / Rear / Wide room vantage
     - Bottom row = Closer / Floor / Rail vantage
     - Center crosshair `(960, 540)` = Centerline symmetry axis (Mike's floor position + Lissajous/radial pulse).

---

## 4. Optional v3 Visual Layer: Monochrome Stage Minimap

To make the spatial geometry immediately legible to viewers without cluttering the footage:

- **Dimensions & Aesthetic**: Compact `150x95` monochrome geometric overlay (`screen`-blended in `gbrp` so black is fully transparent) tucked in a clean corner (bottom-right above credits on 1-cam/2-cam, or top-center above the crosshair on 4-cam).
- **Elements**:
  - Thin horizontal bar at top representing the stage edge.
  - Subtle vertical dotted centerline (`x = 0`) with a small hollow diamond marking Mike's stationary center pillar.
  - Bright white dots for each currently active camera plotted at `(house_x, depth_y)`, labeled with their matching tile tag (`L`, `R`, `TL`, `TR`, `BL`, `BR`).
- **Cross-Camera Sightline Notes**: Moments where one camera visibly films another camera's screen (or captures Mike on the center axis) are logged in `supercut_spatial_v3.yml` with exact timestamps for YouTube chapter notes and the `just3ws.com` process article.

---

## 5. Execution Sequence (Deferred Until v2 Is Locked)

1. **Gate 0 (Prerequisite)**: Finish `v2` review and render `angine-de-poitrine-zouz-salt-shed-2026-11-30-unified-show-v2.mp4`.
2. **Step 1 (Calibration Contact Sheet)**: Extract 1 crisp reference frame from each of the 11 fan operators into a single labeled contact sheet (`v3_camera_contact_sheet.jpg`). Review together with Mike to populate `supercut_spatial_v3.yml` (`house_x`, `depth_y`, `elevation`, `sees_mike`, `sees_cameras`, `adjacent_to`).
3. **Step 2 (15-Second v2-vs-v3 A/B/C Preview)**: Render `angine-de-poitrine-zouz-salt-shed-2026-11-30-v3-ab-preview-r1.mp4` comparing all three options side-by-side in sequence:
   - **A (`v2` baseline)**: *Sarniezz* 4-cam priority-ordered tiles + center Lissajous/radial ring.
   - **B (`v3` clean spatial)**: *Sarniezz* 4-cam room-geometry-ordered tiles + center Lissajous/radial ring (no minimap).
   - **C (`v3` spatial + minimap)**: *Sarniezz* 4-cam room-geometry-ordered tiles + center Lissajous/radial ring + subtle monochrome `150x95` stage/room minimap showing Mike's center pillar and active camera dots.
   - Bonus clip: *Fabienk* 3-cam (`bk rokkit`, `Retro Top 40 Radio`, `Ken Braxton`) testing spatial `L | TR / BR` vs symmetric triptych.
4. **Step 3 (Full v3 Master)**: After sign-off on the A/B preview, render `angine-de-poitrine-zouz-salt-shed-2026-11-30-unified-show-v3.mp4` and archive `supercut_spatial_v3.yml` alongside `v1` and `v2` in Google Drive.
