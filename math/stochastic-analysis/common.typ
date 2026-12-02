// Shared helpers for the stochastic-analysis notes.
// Re-exports the portfolio template and adds a few boxes used throughout.

#import "../../templates/typst/portfolio.typ": *

// "The essence" box: the one idea to remember (本質).
#let essence(body) = block(
  width: 100%,
  inset: (x: 12pt, y: 10pt),
  radius: 3pt,
  stroke: (left: 3pt + rgb("#b23a3a"), rest: 0.5pt + rgb("#b23a3a").lighten(50%)),
  fill: rgb("#b23a3a").lighten(94%),
)[
  #text(weight: "bold", fill: rgb("#b23a3a"))[The essence (本質).]
  #h(0.4em)
  #body
]

// Heuristic explanations that are not proofs.
#let intuition(body) = block(
  width: 100%,
  inset: (x: 12pt, y: 9pt),
  radius: 3pt,
  stroke: 0.5pt + rgb("#c27c0e").lighten(40%),
  fill: rgb("#c27c0e").lighten(93%),
)[
  #text(weight: "bold", fill: rgb("#c27c0e"))[Intuition.]
  #h(0.4em)
  #body
]

#let example-counter = counter("example")
#let example(title: none, body) = {
  example-counter.step()
  let head = if title != none [Example #context example-counter.display() (#title)] else [Example #context example-counter.display()]
  thmbox(head, rgb("#2f6f7a"), body)
}

// Figure from the figures/ directory.
#let fig(name, caption, width: 100%) = figure(
  image("figures/" + name + ".svg", width: width),
  caption: caption,
)

// Notation.
#let qv(x) = $lr(angle.l #x angle.r)$
#let sgn = math.op("sgn")
#let Law = math.op("Law")
#let EE = $bb(E)$
#let PP = $bb(P)$
#let QQ = $bb(Q)$
#let RR = $bb(R)$
#let ind = $bb(1)$
#let F = $cal(F)$
#let G = $cal(G)$
#let N = $cal(N)$

// Source tags.
#let KS(loc) = text(fill: rgb("#555555"))[[KS #loc]]
#let Oks(loc) = text(fill: rgb("#555555"))[[Øks #loc]]

#let references = [
  #heading(numbering: none)[References]
  #set par(hanging-indent: 1.5em)

  [KS] Karatzas, I. and Shreve, S. E. _Brownian Motion and Stochastic Calculus_, 2nd ed. Graduate Texts in Mathematics 113. Springer, 1991 (corrected printing 1998).

  [Øks] Øksendal, B. _Stochastic Differential Equations: An Introduction with Applications_, 6th ed. Springer, 2003.

  Section numbers such as [KS 3.5.1] refer to Chapter 3, Section 5, statement 1 of Karatzas–Shreve; [Øks 8.6.3] refers to Theorem 8.6.3 of Øksendal.
]
