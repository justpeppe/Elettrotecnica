// Single source of truth per 03) Dispense/ — Stile tarato su design.md (Notion Warm Workspace)
// Palette calda (#ffffff / #f6f5f4), testo quasi nero, bordi whisper, accento #0075de / #213183
// Dispense e mappe: layout classico 12pt | Formulario: @preview/cram-snap:0.2.2

#import "@preview/cram-snap:0.2.2": cram-snap, theader
#import "@preview/showybox:2.0.4": showybox

#let blu-accento = rgb("#0075de")
#let blu-reale = blu-accento
#let navy = rgb("#213183")
#let ink = rgb("#0d0d0d") // rgba(0,0,0,0.95)
#let muted = rgb("#615d59") // Cinza Quente
#let light-gray = rgb("#a39e98") // Cinza Claro
#let warm-bg = rgb("#f6f5f4") // Branco Quente
#let row-alt = warm-bg
#let whisper-stroke = 0.75pt + rgb("#e5e4e2") // Bordo whisper rgba(0,0,0,0.1)
#let accent-tint = rgb("#ebf4fd") // Sfondo pill badge
#let warn-accent = rgb("#991b1b")
#let err-accent = warn-accent

#let hrule-top = table.hline(stroke: 1.0pt + blu-accento)
#let hrule-mid = table.hline(stroke: 0.5pt + rgb("#d6d4d0"))
#let hrule-bot = table.hline(stroke: 1.0pt + blu-accento)

#let pill-badge(label) = box(
  fill: accent-tint,
  stroke: 0.5pt + rgb("#cfe4fa"),
  radius: 10pt,
  inset: (x: 7pt, y: 2.5pt),
  text(font: ("Inter", "Avenir Next", "Helvetica Neue"), size: 8.5pt, weight: "medium", fill: blu-accento, label),
)

#let analogia-box(title, body) = showybox(
  breakable: false,
  title: title,
  title-style: (
    color: white,
    weight: "bold",
    sep-thickness: 0pt,
  ),
  frame: (
    title-color: blu-accento,
    border-color: blu-accento,
    body-color: accent-tint,
    thickness: 0.9pt,
    radius: 6pt,
    inset: (x: 11pt, y: 9pt),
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
    body-color: rgb("#fef2f2"),
    thickness: 0.9pt,
    radius: 6pt,
    inset: (x: 11pt, y: 9pt),
  ),
  above: 1.0em,
  below: 1.0em,
)[#body]

#let dispensa-doc(title: "", short-title: none, subtitle: none, indice: false, body) = {
  set page(
    paper: "a4",
    margin: (x: 2.8cm, top: 2.5cm, bottom: 2.5cm),
    header: none,
    footer: align(center, context text(font: ("JetBrains Mono", "Menlo"), size: 9.5pt, fill: muted)[#counter(page).display("1")]),
  )

  set text(
    font: ("Inter", "Avenir Next", "Helvetica Neue"),
    size: 11pt,
    fill: ink,
    lang: "it",
  )
  show math.equation: set text(font: "New Computer Modern Math")
  show raw: set text(font: ("JetBrains Mono", "Menlo"), size: 9.5pt)
  set par(leading: 0.80em, spacing: 1.15em, justify: false)
  set list(tight: false, spacing: 0.9em, indent: 10pt, body-indent: 7pt)
  set enum(tight: false, spacing: 0.9em, indent: 10pt, body-indent: 7pt)
  show list: set block(above: 1.05em, below: 1.15em)
  show enum: set block(above: 1.05em, below: 1.15em)

  let cap-counter = counter("dispensa-cap")
  set heading(numbering: none)
  show heading.where(level: 1): it => {
    cap-counter.step()
    context {
      if cap-counter.get().first() > 1 {
        pagebreak(weak: true)
      }
    }
    block(
      above: 1.7em,
      below: 0.85em,
      sticky: true,
      text(font: ("Inter", "Avenir Next", "Helvetica Neue"), size: 15pt, weight: "bold", fill: navy, it),
    )
  }
  show heading.where(level: 2): it => block(
    above: 1.35em,
    below: 0.75em,
    sticky: true,
    text(font: ("Inter", "Avenir Next", "Helvetica Neue"), size: 12pt, weight: "semibold", fill: ink, it),
  )
  show heading.where(level: 3): it => block(
    above: 1.05em,
    below: 0.55em,
    sticky: true,
    text(font: ("Inter", "Avenir Next", "Helvetica Neue"), size: 10.8pt, weight: "semibold", fill: muted, it),
  )

  if title != "" {
    block(width: 100%, below: 1.8em)[
      #if short-title != none [
        #pill-badge(short-title)
        #v(0.5em)
      ]
      #text(font: ("Inter", "Avenir Next", "Helvetica Neue"), size: 20pt, weight: "bold", fill: ink)[#title]
      #if subtitle != none [
        #v(0.35em)
        #text(size: 10.5pt, fill: muted)[#subtitle]
      ]
    ]
  }

  set table(
    inset: (x: 7pt, y: 6pt),
    stroke: (x: none, y: whisper-stroke),
    align: left + horizon,
    fill: (_, y) => if y > 0 and calc.odd(y) { warm-bg } else { white },
  )
  show table.cell.where(y: 0): set text(
    font: ("Inter", "Avenir Next", "Helvetica Neue"),
    weight: "bold",
    size: 10pt,
    fill: navy,
  )
  show table: set block(above: 0.9em, below: 1.1em)

  // Indice in prima pagina (capitoli e paragrafi), il primo capitolo parte dalla pagina dopo.
  if indice {
    block(below: 0.8em, text(size: 12pt, weight: "bold", fill: navy)[Indice])
    {
      set par(leading: 0.80em, spacing: 0.80em)
      show outline.entry.where(level: 1): it => block(above: 1.15em, text(weight: "semibold", fill: navy, it))
      show outline.entry: set text(size: 10pt)
      outline(title: none, depth: 2, indent: 1.2em)
    }
    pagebreak(weak: true)
  }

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

#let coppia-figure(img1, cap1, img2, cap2) = block(
  breakable: false,
  above: 0.9em,
  below: 0.9em,
  width: 100%,
)[
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 14pt,
    align: center + bottom,
    [
      #image(img1, width: 100%)
      #v(0.3em)
      #text(size: 9pt, style: "italic", fill: muted)[#cap1]
    ],
    [
      #image(img2, width: 100%)
      #v(0.3em)
      #text(size: 9pt, style: "italic", fill: muted)[#cap2]
    ],
  )
]

#let testo-figura(img, cap, img-width: 34%, body) = block(
  breakable: false,
  above: 0.85em,
  below: 0.95em,
  width: 100%,
)[
  #grid(
    columns: (1fr, img-width),
    column-gutter: 16pt,
    align: (left + horizon, center + horizon),
    [#body],
    [
      #image(img, width: 100%)
      #v(0.3em)
      #text(size: 9pt, style: "italic", fill: muted)[#cap]
    ],
  )
]

#let fbox(title, accent: blu-accento, body) = showybox(
  breakable: false,
  frame: (
    border-color: rgb("#d6d4d0"),
    body-color: white,
    thickness: (left: 2.5pt, rest: 0.6pt),
    radius: 4pt,
    inset: (x: 8pt, y: 7pt),
  ),
  above: 0.7em,
  below: 0.7em,
)[
  #text(font: ("Inter", "Avenir Next", "Helvetica Neue"), weight: "bold", size: 8.8pt, fill: accent)[#title]
  #v(3pt)
  #body
]

#let scheda-orizzontale-doc(title: "", subtitle: "", body) = {
  set page(
    paper: "a4",
    flipped: true,
    margin: (x: 1.4cm, top: 1.1cm, bottom: 1.1cm),
    header: none,
    footer: none,
  )
  set text(
    font: ("Inter", "Avenir Next", "Helvetica Neue"),
    size: 9.2pt,
    fill: ink,
    lang: "it",
  )
  show math.equation: set text(font: "New Computer Modern Math")
  set par(leading: 0.62em, spacing: 0.65em, justify: false)

  if title != "" {
    block(width: 100%, below: 0.7em)[
      #grid(
        columns: (1fr, auto),
        align: (left + horizon, right + horizon),
        [
          #text(size: 14pt, weight: "bold", fill: navy)[#title]
          #if subtitle != "" [
            \ #text(size: 8.8pt, fill: muted)[#subtitle]
          ]
        ],
        pill-badge("Blocco 01 · Reti DC Complete"),
      )
    ]
  }

  set table(
    inset: (x: 6pt, y: 5.5pt),
    stroke: (x: none, y: whisper-stroke),
    align: left + horizon,
    fill: (_, y) => if y > 0 and calc.odd(y) { warm-bg } else { white },
  )
  show table.cell.where(y: 0): set text(weight: "bold", size: 8.8pt, fill: navy)
  body
}

#let formulario-doc(title: "", subtitle: "", footer-left: "", body) = {
  set page(
    paper: "a4",
    flipped: false,
    margin: (x: 1.25cm, top: 1.25cm, bottom: 1.70cm),
    footer-descent: 18%,
    footer: context {
      line(length: 100%, stroke: whisper-stroke)
      v(-1pt)
      set text(font: ("Inter", "Avenir Next", "Helvetica Neue"), size: 7.6pt, fill: muted)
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
    text(font: ("Inter", "Avenir Next", "Helvetica Neue"), size: 9.8pt, weight: "bold", fill: blu-accento, it.body),
  )

  if title != "" {
    block(width: 100%, below: 6pt)[
      #align(center)[
        #text(font: ("Inter", "Avenir Next", "Helvetica Neue"), size: 14pt, weight: "bold", fill: navy)[#title]
        #if subtitle != "" [
          \ #text(font: ("Inter", "Avenir Next", "Helvetica Neue"), size: 8.4pt, weight: "medium", fill: muted)[#subtitle]
        ]
      ]
      #v(4pt)
      #line(length: 100%, stroke: 0.9pt + blu-accento)
    ]
  }

  show: cram-snap.with(
    title: none,
    subtitle: none,
    column-number: 2,
    fill-color: "f6f5f4",
    stroke-color: "0075de",
  )

  set table(inset: (x: 4.5pt, y: 5pt))
  show table.cell.where(y: 0): set text(font: ("Inter", "Avenir Next", "Helvetica Neue"), weight: "bold", size: 8.5pt, fill: navy)
  show table: set block(above: 0.6em, below: 0.8em)

  v(-2.4em)
  body
}

// Piano di studi giorno per giorno, stile design-notion.md: carta calda, schede bianche, un solo blu, bollini colorati
#let tipi-giorno = (
  settimana: ("Dispensa a puntate", rgb("#2a9d99")),
  pieno: ("Dispensa intera", rgb("#d6b6f6")),
  esercizi: ("Esercizi e compiti", rgb("#dd5b00")),
  verifica: ("Verifica", rgb("#ff64c8")),
  leggero: ("Leggero", rgb("#a39e98")),
)

#let bollino(tipo) = box(width: 7pt, height: 7pt, radius: 4pt, fill: tipi-giorno.at(tipo).at(1))

#let piano-notion-doc(title: "", subtitle: "", body) = {
  set page(
    paper: "a4",
    margin: (x: 1.7cm, top: 1.6cm, bottom: 1.6cm),
    fill: rgb("#f6f5f4"),
    footer: align(center, context text(size: 8.5pt, fill: rgb("#615d59"))[#counter(page).display("1")]),
  )
  set text(font: ("Inter", "Helvetica Neue"), size: 9.5pt, fill: rgb("#31302e"), lang: "it")
  set par(leading: 0.72em, spacing: 0.9em, justify: false)

  block(width: 100%, fill: rgb("#213183"), radius: 12pt, inset: 18pt, below: 12pt)[
    #text(size: 21pt, weight: "bold", tracking: -0.6pt, fill: white)[#title]
    #v(2pt)
    #text(size: 9.5pt, fill: white)[#subtitle]
  ]
  block(below: 10pt, for (k, v) in tipi-giorno [#bollino(k) #h(3pt) #v.at(0) #h(12pt)])
  body
}

#let scheda-notion(body) = block(width: 100%, fill: white, stroke: 0.75pt + rgb("#e6e6e6"), radius: 8pt, inset: 12pt, below: 10pt, body)

#let settimana-notion(titolo, obiettivo, ..giorni) = {
  block(sticky: true, above: 14pt, below: 7pt)[
    #text(size: 13pt, weight: "bold", tracking: -0.3pt, fill: black)[#titolo]
    #linebreak()
    #text(fill: rgb("#615d59"))[#obiettivo]
  ]
  for g in giorni.pos() {
    block(width: 100%, breakable: false, fill: white, stroke: 0.75pt + rgb("#e6e6e6"), radius: 8pt, inset: (x: 11pt, y: 9pt), below: 5pt)[
      #grid(
        columns: (66pt, 1fr),
        column-gutter: 10pt,
        [#bollino(g.tipo) #h(3pt) #text(weight: "semibold", fill: black)[#g.data]],
        grid(
          columns: (50pt, 1fr),
          column-gutter: 8pt,
          row-gutter: 7pt,
          ..g.fasce.map(f => (text(fill: rgb("#615d59"))[#f.at(0)], f.at(1))).flatten(),
        ),
      )
    ]
  }
}

#let giorno(data, tipo, ..fasce) = (data: data, tipo: tipo, fasce: fasce.pos())
