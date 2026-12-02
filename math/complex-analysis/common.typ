// Shared helpers for the complex-analysis notes.
// Re-exports the portfolio template and adds the boxes used throughout
// (same visual language as the stochastic-analysis notes).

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

// Common mistakes and corrections.
#let pitfall(body) = block(
  width: 100%,
  inset: (x: 12pt, y: 9pt),
  radius: 3pt,
  stroke: 0.5pt + rgb("#7a2f5f").lighten(40%),
  fill: rgb("#7a2f5f").lighten(94%),
)[
  #text(weight: "bold", fill: rgb("#7a2f5f"))[Pitfall.]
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
#let RR = $bb(R)$
#let CC = $bb(C)$
#let ZZ = $bb(Z)$
#let QQ = $bb(Q)$
#let HH = $bb(H)$
#let DD = $bb(D)$
#let PP = $bb(P)$
#let Chat = $hat(bb(C))$
#let Res = math.op("Res")
#let ord = math.op("ord")
#let Aut = math.op("Aut")
#let SL = math.op("SL")
#let PSL = math.op("PSL")
#let GL = math.op("GL")
#let wp = math.class("normal", "℘")
#let dz = $dif z$
#let zb = $overline(z)$

// Source tags.
#let src(body) = text(fill: rgb("#555555"))[[#body]]

#let references = [
  #heading(numbering: none)[References]
  #set par(hanging-indent: 1.5em)

  [Ko] Kodaira, K. _Complex Analysis_. Cambridge Studies in Advanced Mathematics 107. Cambridge University Press, 2007. (Translation of _Fukuso Kaiseki_, Iwanami Shoten, 1977.)

  [KoM] Kodaira, K. _Complex Manifolds and Deformation of Complex Structures_. Grundlehren der mathematischen Wissenschaften 283. Springer, 1986.

  [Ah] Ahlfors, L. V. _Complex Analysis_, 3rd ed. McGraw–Hill, 1979.

  [Fo] Forster, O. _Lectures on Riemann Surfaces_. Graduate Texts in Mathematics 81. Springer, 1981.

  Kodaira's _Complex Analysis_ is the primary reference for the function theory (Notes I–III) and for analytic continuation and Riemann surfaces (Note IV); his _Complex Manifolds_ is the reference for compact complex manifolds, complex tori and deformations (Notes IV–V). Ahlfors and Forster are used for the modular-function proof of Picard's theorem and for Riemann–Hurwitz.
]
