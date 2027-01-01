#let make-glossary(language, data-file: "vuorovaikutus-ja-voima.json", font-size: 10.5pt, row-inset: 4pt) = {
  let data = json(data-file)
  let choice = data.languages.at(language)
  let target-font = if choice.rtl {
    ("Noto Sans Arabic", "Noto Naskh Arabic", "IBM Plex Sans")
  } else if choice.lang == "zh" {
    ("Noto Sans CJK SC", "IBM Plex Sans")
  } else {
    ("IBM Plex Sans", "Noto Sans")
  }
  let target(value) = text(font: target-font, lang: choice.lang, dir: if choice.rtl { rtl } else { ltr }, value)
  heading(level: 2, numbering: none, outlined: false, [Sanasto – #choice.label])
  set text(size: font-size)
  set par(leading: 0.3em, justify: false)
  let cells = ()
  for (i, term) in data.terms.enumerate() {
    cells.push(text(lang: "fi", term.fi))
    cells.push(text(lang: "en", term.en))
    cells.push(target(choice.terms.at(i)))
  }
  table(
    columns: (1fr, 1fr, 1.25fr),
    inset: (x: 4pt, y: row-inset),
    stroke: 0.5pt + gray,
    align: (left + horizon, left + horizon, if choice.rtl { right + horizon } else { left + horizon }),
    table.header([*Suomi*], [*English*], strong(target(choice.header))),
    ..cells,
  )
}


#let make-bilingual-glossary(data-file: "vuorovaikutus-ja-voima.json") = {
  let data = json(data-file)
  heading(level: 2, numbering: none, outlined: false, [Sanasto – Suomi–englanti])
  set text(size: 10.5pt)
  set par(leading: 0.3em, justify: false)
  let cells = ()
  for term in data.terms {
    cells.push(text(lang: "fi", term.fi))
    cells.push(text(lang: "en", term.en))
  }
  table(
    columns: (1fr, 1fr),
    inset: (x: 4pt, y: 4pt),
    stroke: 0.5pt + gray,
    align: left + horizon,
    table.header([*Suomi*], [*English*]),
    ..cells,
  )
}





#let make-electric-glossary(language: none) = {
  if language == none {
    make-bilingual-glossary(data-file: "sahkooppi.json")
  } else {
    make-glossary(language, data-file: "sahkooppi.json")
  }
}
