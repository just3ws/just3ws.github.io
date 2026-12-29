#set page(width: 16in, height: 9in, margin: 0.7in, fill: rgb("#10212a"))
#set text(font: "Helvetica Neue", size: 30pt, fill: rgb("#f2f4ed"))
#set par(leading: 0.55em)
#let mint = rgb("#8de1c3")
#let gold = rgb("#f4c26b")
#let muted = rgb("#aab8bb")
#let slide(title, body, label: "SCMC · SOFTWARE CRAFTSMANSHIP", break_after: true) = {
  set align(left)
  text(size: 15pt, weight: "medium", fill: mint)[#label]
  v(0.55in)
  text(size: 42pt, weight: "bold")[#title]
  v(0.35in)
  text(size: 25pt, fill: muted)[#body]
  v(1fr)
  line(length: 100%, stroke: (paint: rgb("#38515a"), thickness: 1pt))
  v(0.15in)
  text(size: 13pt, fill: muted)[Words That Let Us Steer · Mike Hall · synthetic narration using a local model of Mike's voice]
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
