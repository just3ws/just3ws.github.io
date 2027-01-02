// Shared Digital Patina & Editorial Craft theme for Typst video decks.
// Source of truth: _sass/_p_variables.scss
// Drift guard: bin/validate_obs_setup.rb asserts core tokens match exactly.

// Core Warm Paper & Sumi Ink Palette (must match _sass/_p_variables.scss)
#let paper-canvas = rgb("#faf8f5")
#let paper-card = rgb("#ffffff")
#let paper-subtle = rgb("#f4f0e8")
#let paper-code = rgb("#f3f4f6")

#let ink-main = rgb("#1e232a")
#let ink-heading = rgb("#0f172a")
#let ink-muted = rgb("#525866")
#let ink-meta = rgb("#64748b")

#let border-book = rgb("#e3dfd7")
#let border-subtle = rgb("#eeebe3")

#let teal-craftsman = rgb("#0f766e")
#let teal-hover = rgb("#115e59")
#let amber-accent = rgb("#b45309")
#let cobalt-link = rgb("#1d4ed8")

// Dark sumi-ink counterpart for cinema chapter plates cutting to/from real video
#let sumi-canvas = ink-main
#let sumi-card = rgb("#262c35")
#let sumi-pill = rgb("#15191f")
#let sumi-border = rgb("#39414d")
#let sumi-muted = rgb("#b4bbc6")
#let sumi-teal = rgb("#2dd4bf")
#let sumi-amber = rgb("#d97706")

// Typography stacks (Typst local fonts: Charter & FiraCode Nerd Font Mono are installed)
#let font-serif = ("Charter", "Iowan Old Style", "Baskerville", "Georgia")
#let font-sans = ("Avenir Next", "Helvetica Neue", "Arial")
#let font-mono = ("FiraCode Nerd Font Mono", "Menlo")

// Apply base page/text styling for either "paper" (light site match) or "sumi" (dark video cut)
#let apply-digital-patina(mode: "paper", body-size: 20pt, margin: (x: 0.75in, y: 0.55in)) = {
  let bg = if mode == "sumi" { sumi-canvas } else { paper-canvas }
  let fg = if mode == "sumi" { paper-canvas } else { ink-main }
  set page(width: 16in, height: 9in, margin: margin, fill: bg)
  set text(font: font-sans, size: body-size, fill: fg)
}
