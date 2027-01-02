#import "../_theme/digital-patina.typ": *

#set page(width: 16in, height: 9in, margin: (x: 1.1in, y: 0.9in), fill: paper-subtle)
#set text(font: font-sans, size: 28pt, fill: ink-main)
#set par(leading: 0.55em)
#let mint = teal-craftsman
#let gold = amber-accent
#let muted = ink-muted
#let slide(title, body, label: "SCMC · SOFTWARE CRAFTSMANSHIP", break_after: true) = {
  set align(left)
  v(0.35in)
  text(font: font-mono, size: 13pt, weight: "bold", fill: mint, tracking: 0.08em)[#label]
  v(0.28in)
  line(length: 1.4in, stroke: 3pt + gold)
  v(0.45in)
  text(font: font-serif, size: 48pt, weight: "bold", fill: ink-heading)[#title]
  v(0.35in)
  text(size: 26pt, fill: muted)[#body]
  v(1fr)
  line(length: 100%, stroke: (paint: border-book, thickness: 1pt))
  v(0.15in)
  text(font: font-mono, size: 11.5pt, fill: muted)[Words That Let Us Steer · Mike Hall · synthetic narration using a local model of Mike's voice]
  if break_after { pagebreak() }
}

#slide[Words That Let Us Steer][Software craftsmanship with AI · narrated preview]
#slide[The loop got shorter][Describe → change → inspect → revise]
#slide[The archive importer][100 episodes · checkpoint at 40 · crash after write]
#slide[Two separate promises][Repeat safely ≠ continue from a checkpoint]
#slide[Connascence][Two elements share a change obligation]
#slide[Locality and degree][Where does the dependency live, and how far does it spread?]
#slide[Give AI a checkable request][Domain meaning + concrete failure + observable result]
#slide[Learning by making][A shared word can connect experience to a wider conversation]
#slide([Smooth is fast], [Name the behavior · inspect the relationship · check the result], break_after: false)
