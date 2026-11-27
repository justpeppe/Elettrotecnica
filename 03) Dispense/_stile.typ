// Single source of truth per 03) Dispense/ — Wrapper bloccato su Typst Universe
// Dispense e mappe: @preview/non-boring-notes:0.3.1 | Formulario: @preview/cram-snap:0.2.2

#import "@preview/non-boring-notes:0.3.1": *
#import "@preview/cram-snap:0.2.2": cram-snap, theader
#import "@preview/showybox:2.0.4": showybox

#let navy = rgb("#0f3d68")
#let ink = rgb("#1e293b")
#let muted = rgb("#475569")
#let row-alt = rgb("#f8fafc")
#let warn-accent = rgb("#9a3412")
#let err-accent = rgb("#991b1b")

#let hrule-top = table.hline(stroke: 1.1pt + navy)
#let hrule-mid = table.hline(stroke: 0.55pt + navy)
#let hrule-bot = table.hline(stroke: 1.1pt + navy)

#let dispensa-doc(title: "", short-title: none, subtitle: none, body) = {
  set page(margin: (x: 2.1cm, top: 2.35cm, bottom: 2.2cm), header-ascent: 18%)

  show: template.with(
    title: title,
    short_title: short-title,
    subtitle: subtitle,
    paper_size: "a4",
    text_lang: "it",
    toc: false,
    show_prefix: false,
    show_numbering: false,
    fancy_header: true,
    accent: "#0f3d68",
    paragraph_indent: 0pt,
    justify: false,
    updated_date: false,
    text_font: ("Libertinus Serif", "Georgia"),
    math_font: "New Computer Modern Math",
    code_font: ("Menlo", "DejaVu Sans Mono"),
  )

  show heading.where(level: 1): set heading(numbering: none)
  set par(leading: 0.96em, spacing: 1.15em, justify: false)
  set list(tight: false, spacing: 1.05em, indent: 10pt, body-indent: 6pt)
  set enum(tight: false, spacing: 1.05em, indent: 10pt, body-indent: 6pt)

  set table(
    inset: (x: 6pt, y: 5.5pt),
    stroke: none,
    align: left + horizon,
    fill: (_, y) => if y > 0 and calc.odd(y) { row-alt } else { white },
  )
  show table.cell.where(y: 0): set text(font: "Avenir Next", weight: "bold", size: 9pt, fill: navy)
  show table: set block(above: 0.9em, below: 1.1em)

  show figure.where(kind: image): it => block(
    above: 0.9em,
    below: 0.9em,
    align(center)[
      #it.body
      #v(0.35em)
      #text(size: 8.5pt, style: "italic", fill: muted)[#it.caption]
    ],
  )

  body
}

#let fbox(title, accent: navy, body) = showybox(
  breakable: false,
  frame: (
    border-color: accent,
    body-color: accent.lighten(95%),
    thickness: (left: 2.5pt, rest: 0pt),
    radius: 2pt,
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
    text(font: "Avenir Next", size: 9.8pt, weight: "bold", fill: navy, it.body),
  )

  if title != "" {
    block(width: 100%, below: 6pt)[
      #align(center)[
        #text(font: "Avenir Next", size: 14pt, weight: "bold", fill: navy)[#title]
        #if subtitle != "" [
          \ #text(font: "Avenir Next", size: 8.4pt, weight: "semibold", fill: muted)[#subtitle]
        ]
      ]
      #v(4pt)
      #line(length: 100%, stroke: 1.1pt + navy)
    ]
  }

  show: cram-snap.with(
    title: none,
    subtitle: none,
    column-number: 2,
    fill-color: "f8fafc",
    stroke-color: "0f3d68",
  )

  set table(inset: (x: 4.5pt, y: 5pt))
  show table.cell.where(y: 0): set text(font: "Avenir Next", weight: "bold", size: 8.5pt, fill: navy)
  show table: set block(above: 0.6em, below: 0.8em)

  v(-2.4em)
  body
}
