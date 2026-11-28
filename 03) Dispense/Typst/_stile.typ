// Single source of truth per 03) Dispense/ — Stile Unico Clean Blu Reale (#0038a8) layout classico 12pt
// Dispense e mappe: layout classico LaTeX 12pt | Formulario: @preview/cram-snap:0.2.2

#import "@preview/cram-snap:0.2.2": cram-snap, theader
#import "@preview/showybox:2.0.4": showybox

#let blu-reale = rgb("#0038a8")
#let navy = blu-reale
#let ink = rgb("#111827")
#let muted = rgb("#475569")
#let row-alt = rgb("#f8fafc")
#let warn-accent = rgb("#991b1b")
#let err-accent = rgb("#991b1b")

#let hrule-top = table.hline(stroke: 1.0pt + blu-reale)
#let hrule-mid = table.hline(stroke: 0.5pt + blu-reale)
#let hrule-bot = table.hline(stroke: 1.0pt + blu-reale)

#let analogia-box(title, body) = showybox(
  breakable: false,
  title: title,
  title-style: (
    color: white,
    weight: "bold",
    sep-thickness: 0pt,
  ),
  frame: (
    title-color: blu-reale,
    border-color: blu-reale,
    body-color: white,
    thickness: 1.0pt,
    radius: 5.5pt,
    inset: (x: 10pt, y: 8pt),
  ),
  above: 1.0em,
  below: 1.0em,
)[#body]

#let attenzione-box(title, body) = showybox(
  breakable: false,
  title: title,
  title-style: (
    color: white,
    weight: "bold",
    sep-thickness: 0pt,
  ),
  frame: (
    title-color: warn-accent,
    border-color: warn-accent,
    body-color: white,
    thickness: 1.0pt,
    radius: 5.5pt,
    inset: (x: 10pt, y: 8pt),
  ),
  above: 1.0em,
  below: 1.0em,
)[#body]

#let dispensa-doc(title: "", short-title: none, subtitle: none, body) = {
  set page(
    paper: "a4",
    margin: (x: 2.5cm, top: 2.5cm, bottom: 2.5cm),
    header: none,
    footer: align(center, context text(size: 10.5pt, fill: ink)[#counter(page).display("1")]),
  )

  set text(
    font: ("New Computer Modern", "Libertinus Serif", "Georgia"),
    size: 12pt,
    fill: ink,
    lang: "it",
  )
  show math.equation: set text(font: "New Computer Modern Math")
  set par(leading: 0.82em, spacing: 1.08em, justify: false)
  set list(tight: false, spacing: 0.85em, indent: 10pt, body-indent: 6pt)
  set enum(tight: false, spacing: 0.9em, indent: 10pt, body-indent: 6pt)

  set heading(numbering: none)
  show heading.where(level: 1): it => block(
    above: 1.25em,
    below: 0.6em,
    text(size: 14.5pt, weight: "bold", fill: ink, it),
  )
  show heading.where(level: 2): it => block(
    above: 1.2em,
    below: 0.55em,
    text(size: 12.5pt, weight: "bold", fill: blu-reale, it),
  )

  if title != "" {
    v(0.4em)
    align(center)[
      #if short-title != none [
        #text(size: 16pt, weight: "bold", fill: ink)[#short-title] \
        #v(0.25em)
      ]
      #text(size: 15.5pt, fill: ink)[#title]
      #if subtitle != none [
        \ #v(0.55em)
        #text(size: 11.5pt, fill: muted)[#subtitle]
      ]
    ]
    v(1.3em)
  }

  set table(
    inset: (x: 6pt, y: 5.5pt),
    stroke: none,
    align: left + horizon,
    fill: (_, y) => if y > 0 and calc.odd(y) { row-alt } else { white },
  )
  show table.cell.where(y: 0): set text(weight: "bold", size: 10.5pt, fill: blu-reale)
  show table: set block(above: 0.9em, below: 1.1em)

  show figure.where(kind: image): it => block(
    above: 0.9em,
    below: 0.9em,
    align(center)[
      #it.body
      #v(0.35em)
      #text(size: 9.5pt, style: "italic", fill: muted)[#it.caption]
    ],
  )

  body
}

#let fbox(title, accent: blu-reale, body) = showybox(
  breakable: false,
  frame: (
    border-color: accent,
    body-color: white,
    thickness: (left: 2.5pt, rest: 0.5pt),
    radius: 3pt,
    inset: (x: 8pt, y: 7pt),
  ),
  above: 0.7em,
  below: 0.7em,
)[
  #text(font: "Avenir Next", weight: "bold", size: 8.8pt, fill: accent)[#title]
  #v(3pt)
  #body
]

#let formulario-doc(title: "", subtitle: "", footer-left: "", body) = {
  set page(
    paper: "a4",
    flipped: false,
    margin: (x: 1.25cm, top: 1.25cm, bottom: 1.70cm),
    footer-descent: 18%,
    footer: context {
      line(length: 100%, stroke: 0.4pt + rgb("#cbd5e1"))
      v(-1pt)
      set text(font: "Avenir Next", size: 7.6pt, fill: muted)
      grid(
        columns: (1fr, auto),
        [#footer-left],
        [Pagina #counter(page).display("1 / 1", both: true)],
      )
    },
  )

  set text(font: ("Libertinus Serif", "Georgia"), size: 9.4pt, fill: ink, lang: "it")
  show math.equation: set text(font: "New Computer Modern Math")
  set par(leading: 0.90em, spacing: 1.0em, justify: false)
  set list(tight: false, spacing: 0.72em, body-indent: 0.45em)

  show heading.where(level: 2): it => block(
    above: 1.15em,
    below: 0.55em,
    text(font: "Avenir Next", size: 9.8pt, weight: "bold", fill: blu-reale, it.body),
  )

  if title != "" {
    block(width: 100%, below: 6pt)[
      #align(center)[
        #text(font: "Avenir Next", size: 14pt, weight: "bold", fill: blu-reale)[#title]
        #if subtitle != "" [
          \ #text(font: "Avenir Next", size: 8.4pt, weight: "semibold", fill: muted)[#subtitle]
        ]
      ]
      #v(4pt)
      #line(length: 100%, stroke: 1.1pt + blu-reale)
    ]
  }

  show: cram-snap.with(
    title: none,
    subtitle: none,
    column-number: 2,
    fill-color: "f8fafc",
    stroke-color: "0038a8",
  )

  set table(inset: (x: 4.5pt, y: 5pt))
  show table.cell.where(y: 0): set text(font: "Avenir Next", weight: "bold", size: 8.5pt, fill: blu-reale)
  show table: set block(above: 0.6em, below: 0.8em)

  v(-2.4em)
  body
}
