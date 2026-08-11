// SPDX-License-Identifier: ISC
// SPDX-FileCopyrightText: 2025 JohnnyJayJay

#let defs = ("Definition", "Theorem", "Lemma", "Corollary",).map(type => (type, counter(type),)).to-dict()

#let definition(type: "Definition", title: none, content) = block[
  #let c = defs.at(type)
  #c.step()

  *#type #context {c.display()}#{if title != none [ (#title)]}.* #text(style: "italic", content)
]

#let example-count = counter("example")
#let example(title: none, it) = block(
  breakable: true,
  inset: 1em,
  fill: blue.lighten(90%), [
  #example-count.step()
  #context {
    strong(delta: -300, heading(numbering: none, outlined: false, level: 3, [Example #example-count.display(): #title]))
  }

  #it
])

#let proof(it) = text(style: "normal", [_Proof._ #it #sym.qed])
