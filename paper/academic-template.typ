// Academic paper template for Typst 0.15.x
// Self-contained Chinese + English mathematical typesetting (no external packages required).

#let accent-crimson = rgb("#8b261d")
#let accent-slate = rgb("#2c3e50")
#let soft-rule = luma(150)

// Main show-rule template
#let academic-paper(
  title-en: [],
  title-zh: [],
  subtitle: none,
  subtitle-en: none,
  short-title: [],
  author: [],
  author-note: none,
  date: [],
  msc: none,
  abstract-zh: none,
  keywords-zh: none,
  abstract-en: none,
  keywords-en: none,
  body,
) = {
  set document(
    title: "An Extremely Stupid Conditional Proof of the Goldbach Conjecture with Large Language Models",
    author: "林懿伦",
  )

  set page(
    paper: "a4",
    margin: (top: 2.6cm, bottom: 2.5cm, x: 2.4cm),
    header-ascent: 32%,
    footer-descent: 32%,
    header: context {
      if counter(page).get().first() > 1 {
        set text(size: 8.5pt, fill: luma(95), font: ("New Computer Modern", "Noto Serif CJK SC"))
        let p = counter(page).get().first()
        if calc.even(p) {
          grid(
            columns: (1fr, auto),
            align: (left, right),
            [#short-title],
            [#author],
          )
        } else {
          grid(
            columns: (auto, 1fr),
            align: (left, right),
            [#author],
            [#emph[An Extremely Stupid Conditional Proof of the Goldbach Conjecture]],
          )
        }
        v(-0.45em)
        line(length: 100%, stroke: 0.35pt + luma(175))
      }
    },
    footer: context {
      set text(size: 9pt, fill: luma(80), font: "New Computer Modern")
      align(center, counter(page).display("1"))
    },
  )

  // Base serif + CJK fonts
  set text(
    font: ("New Computer Modern", "Noto Serif CJK SC"),
    size: 10.2pt,
    lang: "zh",
    region: "cn",
    fill: luma(20),
  )

  show math.equation: set text(font: ("New Computer Modern Math", "Noto Serif CJK SC"))
  show math.equation.where(block: true): set block(above: 0.85em, below: 0.85em)
  set math.equation(numbering: "(1)", supplement: "式")
  show ref: it => {
    let el = it.element
    if el != none and el.func() == heading {
      let num = numbering(el.numbering, ..counter(heading).at(el.location()))
      [#num]
    } else if el != none and el.func() == math.equation {
      let num = numbering(el.numbering, ..counter(math.equation).at(el.location()))
      [式 #num]
    } else {
      it
    }
  }

  // Academic paragraph rhythm
  set par(
    justify: true,
    leading: 0.78em,
    spacing: 0.78em,
    first-line-indent: (amount: 2em, all: false),
  )

  // Headings
  set heading(numbering: "1.1")
  show heading: set text(font: ("New Computer Modern", "Noto Sans CJK SC"), weight: "bold", fill: luma(15))
  show heading: set par(first-line-indent: 0em)
  show heading.where(level: 1): it => {
    v(1.45em, weak: true)
    block(below: 0.75em, sticky: true)[
      #set text(size: 13pt)
      #if it.numbering != none {
        counter(heading).display(it.numbering)
        h(0.6em)
      }
      #it.body
    ]
  }
  show heading.where(level: 2): it => {
    v(1.15em, weak: true)
    block(below: 0.55em, sticky: true)[
      #set text(size: 11.2pt)
      #if it.numbering != none {
        counter(heading).display(it.numbering)
        h(0.55em)
      }
      #it.body
    ]
  }
  show heading.where(level: 3): it => {
    v(0.9em, weak: true)
    block(below: 0.4em, sticky: true)[
      #set text(size: 10.3pt)
      #if it.numbering != none {
        counter(heading).display(it.numbering)
        h(0.45em)
      }
      #it.body
    ]
  }

  // Emphasis and raw code
  show strong: set text(font: ("New Computer Modern", "Noto Sans CJK SC"), weight: "bold")
  show raw: set text(font: ("DejaVu Sans Mono", "Noto Sans Mono CJK SC"), size: 8.4pt)

  // Lists
  set list(indent: 1.2em, body-indent: 0.5em, spacing: 0.52em)
  set enum(indent: 1.2em, body-indent: 0.5em, spacing: 0.52em)

  // Figures & captions
  set figure(gap: 0.6em)
  show figure: set block(above: 1.1em, below: 1.1em, breakable: false)
  show figure.where(kind: table): set block(breakable: true)
  show figure.where(kind: table): set figure.caption(position: top)
  show figure.caption: it => {
    set text(size: 9pt, fill: luma(45))
    set par(justify: true, first-line-indent: 0em, leading: 0.65em)
    block(width: 96%)[#strong[#it.supplement #context it.counter.display(it.numbering)]#it.separator#it.body]
  }
  show figure.where(kind: image): set figure(supplement: "图")
  show figure.where(kind: table): set figure(supplement: "表")
  show table.cell: set par(justify: false, first-line-indent: 0em)

  // Footnotes
  set footnote.entry(separator: line(length: 30%, stroke: 0.4pt + luma(130)))
  show footnote.entry: set text(size: 8.5pt, fill: luma(50))

  // Links
  show link: set text(fill: rgb("#1d4e78"))

  // --- Title Page Header Block ---
  align(center)[
    #v(0.05em)
    #text(size: 14.2pt, weight: "bold", font: "New Computer Modern")[#title-en]
    #if subtitle-en != none [
      #v(0.18em)
      #text(size: 9.0pt, style: "italic", fill: luma(70), font: "New Computer Modern")[#subtitle-en]
    ]
    #v(0.28em)
    #text(size: 12.2pt, weight: "bold", font: ("New Computer Modern", "Noto Sans CJK SC"))[#title-zh]
    #if subtitle != none [
      #v(0.16em)
      #text(size: 9.6pt, fill: luma(65))[#subtitle]
    ]
    #v(0.42em)
    #text(size: 10.3pt)[#author]#if author-note != none [#footnote(numbering: "*")[#author-note]]
    #v(0.14em)
    #text(size: 8.6pt, fill: luma(90))[#date]
    #v(0.32em)
    #line(length: 100%, stroke: 0.65pt + luma(40))
  ]

  // Chinese & English Abstracts
  if abstract-zh != none [
    #block(width: 100%, inset: (x: 0.7em, y: 0.35em))[
      #set text(size: 8.85pt)
      #set par(leading: 0.62em, first-line-indent: 0em, spacing: 0.42em, justify: true)
      #strong[摘要：]#abstract-zh
      #if keywords-zh != none [
        #v(0.25em)
        #strong[关键词：]#keywords-zh
      ]
    ]
  ]

  if abstract-en != none [
    #block(width: 100%, inset: (x: 0.7em, y: 0.28em))[
      #set text(size: 8.55pt, lang: "en")
      #set par(leading: 0.58em, first-line-indent: 0em, spacing: 0.38em, justify: true)
      #strong[Abstract. ]#abstract-en
      #if keywords-en != none [
        #v(0.22em)
        #strong[Keywords: ]#keywords-en
      ]
      #if msc != none [
        #v(0.16em)
        #strong[MSC 2020: ]#msc
      ]
    ]
  ]

  line(length: 100%, stroke: 0.45pt + luma(140))
  v(0.35em)

  body
}

// Switch to Appendix numbering (附录 A, A.1, 附录 B, B.1, ...)
// Each top-level appendix (and subsequent unnumbered top-level section such as References)
// starts cleanly on its own page.
#let start-appendix(body) = {
  counter(heading).update(0)
  set heading(numbering: (..nums) => {
    let ns = nums.pos()
    if ns.len() == 1 {
      "附录 " + numbering("A", ..ns)
    } else {
      numbering("A.1", ..ns)
    }
  })
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(below: 0.75em, sticky: true)[
      #set text(size: 13pt)
      #if it.numbering != none {
        counter(heading).display(it.numbering)
        h(0.6em)
      }
      #it.body
    ]
  }
  body
}

// Formal academic environments
#let env-block(label-text, title: none, fill: none, stroke: none, body) = {
  block(
    width: 100%,
    above: 0.95em,
    below: 0.95em,
    inset: if fill != none or stroke != none { (x: 10pt, y: 7.5pt) } else { (left: 0pt, y: 2pt) },
    fill: fill,
    stroke: stroke,
    radius: if fill != none { 1.5pt } else { 0pt },
    breakable: true,
  )[
    #set par(first-line-indent: 0em, spacing: 0.55em, leading: 0.74em)
    #strong[#label-text#if title != none [（#title）].]#h(0.45em)#body
  ]
}

#let postulate(num: "", title: none, body) = env-block(
  [公设 #num],
  title: title,
  fill: rgb("#faf6f5"),
  stroke: (left: 2.2pt + accent-crimson),
  body,
)

#let definition(num: "", title: none, body) = env-block(
  [定义 #num],
  title: title,
  fill: rgb("#f6f8fa"),
  stroke: (left: 1.8pt + accent-slate),
  body,
)

#let theorem(num: "", title: none, body) = env-block(
  [定理 #num],
  title: title,
  fill: rgb("#f7f8f9"),
  stroke: (left: 1.8pt + rgb("#3b5c7a")),
  body,
)

#let proposition(num: "", title: none, body) = env-block(
  [命题 #num],
  title: title,
  fill: rgb("#f7f8f9"),
  stroke: (left: 1.4pt + luma(110)),
  body,
)

#let lemma(num: "", title: none, body) = env-block(
  [引理 #num],
  title: title,
  fill: luma(248),
  stroke: (left: 1.4pt + luma(135)),
  body,
)

#let corollary(num: "", title: none, body) = env-block(
  [推论 #num],
  title: title,
  fill: rgb("#f7f8f9"),
  stroke: (left: 1.4pt + rgb("#5b7a94")),
  body,
)

#let remark(title: none, body) = block(
  width: 100%,
  above: 0.75em,
  below: 0.75em,
  breakable: true,
)[
  #set par(first-line-indent: 0em, spacing: 0.55em, leading: 0.75em)
  #strong[注#if title != none [（#title）].]#h(0.45em)#body
]

#let proof(title: "证明", body) = block(
  width: 100%,
  above: 0.65em,
  below: 0.9em,
  breakable: true,
)[
  #set par(first-line-indent: 0em, spacing: 0.55em, leading: 0.75em)
  #emph[#title.]#h(0.45em)#body#h(0.6em)#h(1fr)$square$
]

// Academic three-line table (booktabs style)
#let booktabs-table(columns: auto, align: left + horizon, inset: (x: 5pt, y: 4.5pt), text-size: 9pt, header: (), ..rows) = {
  set text(size: text-size)
  set par(justify: false, first-line-indent: 0em, leading: 0.62em)
  let ncol = header.len()
  table(
    columns: columns,
    align: align,
    inset: inset,
    stroke: none,
    table.hline(stroke: 1.0pt + luma(25)),
    table.header(
      ..header.map(h => strong(h)),
      table.hline(stroke: 0.5pt + luma(45)),
    ),
    ..rows.pos(),
    table.hline(stroke: 1.0pt + luma(25)),
  )
}

// Bibliography helper with hanging indent
#let bib-item(n, body) = block(
  width: 100%,
  above: 0.34em,
  below: 0.34em,
  breakable: false,
)[
  #set par(first-line-indent: 0em, hanging-indent: 2.3em, leading: 0.68em, justify: true)
  #set text(size: 8.9pt, lang: "en")
  #box(width: 2.1em)[[#n]]#h(0.2em)#body
]

// Unnumbered equation shortcut and numbered equation shortcut
#let eqnum(body) = math.equation(block: true, numbering: "(1)", body)
