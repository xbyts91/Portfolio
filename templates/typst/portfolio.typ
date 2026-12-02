// Shared Typst setup for the portfolio.

#let thmbox(title, color, body) = block(
  width: 100%,
  inset: (x: 12pt, y: 10pt),
  radius: 3pt,
  stroke: (left: 3pt + color, rest: 0.5pt + color.lighten(50%)),
  fill: color.lighten(92%),
)[
  #text(weight: "bold", fill: color)[#title]
  #h(0.5em)
  #body
]

#let theorem-counter = counter("theorem")
#let def-counter = counter("definition")
#let prop-counter = counter("proposition")
#let lemma-counter = counter("lemma")
#let remark-counter = counter("remark")

#let theorem(title: none, body) = {
  theorem-counter.step()
  let num = context theorem-counter.display()
  let head = if title != none [Theorem #num (#title)] else [Theorem #num]
  thmbox(head, rgb("#1a4f8a"), body)
}

#let definition(title: none, body) = {
  def-counter.step()
  let num = context def-counter.display()
  let head = if title != none [Definition #num (#title)] else [Definition #num]
  thmbox(head, rgb("#276749"), body)
}

#let proposition(title: none, body) = {
  prop-counter.step()
  let num = context prop-counter.display()
  let head = if title != none [Proposition #num (#title)] else [Proposition #num]
  thmbox(head, rgb("#6b3fa0"), body)
}

#let lemma(title: none, body) = {
  lemma-counter.step()
  let num = context lemma-counter.display()
  let head = if title != none [Lemma #num (#title)] else [Lemma #num]
  thmbox(head, rgb("#b45309"), body)
}

#let remark(body) = {
  remark-counter.step()
  let num = context remark-counter.display()
  thmbox([Remark #num], rgb("#555555"), body)
}

#let proof(body) = block(width: 100%, inset: (left: 12pt))[
  #text(style: "italic")[Proof.] #body #h(1fr) $square$
]

#let code(lang, body) = block(
  width: 100%,
  inset: 10pt,
  radius: 3pt,
  fill: rgb("#f5f5f5"),
  stroke: 0.5pt + rgb("#cccccc"),
)[
  #text(size: 8.5pt, fill: rgb("#444444"))[_#lang _]
  #v(2pt)
  #raw(body, lang: lang)
]

#let portfolio(
  title,
  subtitle: "Notes",
  author: "Leo",
  reference: none,
  body,
) = {
  set page(
    paper: "a4",
    margin: (top: 2.5cm, bottom: 2.5cm, left: 3cm, right: 3cm),
    numbering: "1",
    number-align: center,
  )
  set text(font: "New Computer Modern", size: 11pt, lang: "en")
  set par(justify: true, leading: 0.65em)
  set heading(numbering: "1.1")

  align(center)[
    #v(3cm)
    #text(size: 22pt, weight: "bold")[#title]
    #v(0.4cm)
    #text(size: 14pt, fill: rgb("#555555"))[#subtitle]
    #v(0.6cm)
    #line(length: 60%, stroke: 0.8pt + rgb("#aaaaaa"))
    #v(0.6cm)
    #text(size: 12pt)[#author]
    #v(0.2cm)
    #if reference != none {
      text(size: 11pt, fill: rgb("#666666"))[#reference]
    }
    #v(3cm)
  ]

  pagebreak()
  outline(indent: 1.5em, depth: 2)
  pagebreak()
  body
}
