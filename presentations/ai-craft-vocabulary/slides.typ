#set page(width: 16in, height: 9in, margin: 0.7in, fill: rgb("#10212a"))
#set text(font: "Helvetica Neue", size: 30pt, fill: rgb("#f2f4ed"))
#set par(leading: 0.55em)
#let mint = rgb("#8de1c3")
#let gold = rgb("#f4c26b")
#let muted = rgb("#aab8bb")
#let slide(title, body, label: "SCMC · SOFTWARE CRAFTSMANSHIP") = {
  set align(left)
  text(size: 15pt, weight: "medium", fill: mint)[#label]
  v(0.55in)
  text(size: 42pt, weight: "bold")[#title]
  v(0.35in)
  text(size: 25pt, fill: muted)[#body]
  v(1fr)
  line(length: 100%, stroke: (paint: rgb("#38515a"), thickness: 1pt))
  v(0.15in)
  text(size: 13pt, fill: muted)[Words That Let Us Steer · Mike Hall · automated run-through with synthetic narration]
  pagebreak()
}

#slide[Words That Let Us Steer][Software craftsmanship with AI · 32-minute talk plus discussion]
#slide[The loop got shorter][Describe → change → inspect → revise]
#slide[The old questions still apply][What should it do? What would count as correct?]
#slide[The archive importer][100 episodes · checkpoint at 40 · crash after write]
#slide[Two promises][Repeat safely ≠ continue from a checkpoint]
#slide[Idempotence][Repeating the operation has the same intended effect]
#slide[Resumability][Continue from a saved, confirmed point]
#slide[Make the failure visible][Write 40 → crash → retry → one catalog entry]
#slide[Connascence][Two elements must change together to preserve correctness]
#slide[Position carries meaning][Caller and method both remember the argument order]
#slide[Coupling is a relationship][Ask where it lives, how strong it is, and how far it spreads]
#slide[Locality and degree][How far apart? How many elements share the obligation?]
#slide[Conway's Law][Inspect the technical seam and the human conversation]
#slide[Give AI a checkable request][Domain meaning + concrete failure + observable result]
#slide[The term is a handle][A label helps when it points to behavior we can inspect]
#slide[Three takeaways][Name the behavior · inspect shared change · pair words with evidence]
#slide[Smooth is fast][What word helped you see an old problem differently?]
