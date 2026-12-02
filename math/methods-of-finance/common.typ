// Shared helpers for the methods-of-finance notes.
// Same visual language as the stochastic-analysis and complex-analysis notes.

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
#let EE = $bb(E)$
#let PP = $bb(P)$
#let RR = $bb(R)$
#let ind = $bb(1)$
#let one = $underline(1)$
#let F = $cal(F)$
#let N = $cal(N)$
#let M = $cal(M)$
#let D = $cal(D)$
#let qv(x) = $lr(angle.l #x angle.r)$
#let esssup = math.op("ess sup", limits: true)
#let Cov = math.op("Cov")

// Source tags: [MMF 1.4.2] = Karatzas–Shreve, Methods of Mathematical Finance,
// Chapter 1, Section 4, statement 2.
#let MMF(loc) = text(fill: rgb("#555555"))[[MMF #loc]]

#let references = [
  #heading(numbering: none)[References]
  #set par(hanging-indent: 1.5em)

  [MMF] Karatzas, I. and Shreve, S. E. _Methods of Mathematical Finance_. Applications of Mathematics 39. Springer, 1998.

  [KS] Karatzas, I. and Shreve, S. E. _Brownian Motion and Stochastic Calculus_, 2nd ed. Graduate Texts in Mathematics 113. Springer, 1991.

  Labels such as [MMF 1.4.2] refer to statement 2 of Section 4 of Chapter 1 of _Methods of Mathematical Finance_ (here Theorem 1.4.2); equation numbers such as (2.4.11) follow the same convention. Remarks on later literature (e.g. Delbaen–Schachermayer) are standard facts quoted for context, not results of [MMF]. The companion notes on stochastic analysis (Brownian motion, Girsanov, stochastic integration) are referred to as "the stochastic-analysis notes".
]
