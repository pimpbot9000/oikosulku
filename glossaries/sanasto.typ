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
  let data = json("sahkooppi.json")
  let choice = if language == none { none } else { data.languages.at(language) }
  let label = if choice == none { "Suomi–englanti" } else { choice.label }
  let target-font = if choice != none and choice.rtl {
    ("Noto Sans Arabic", "Noto Naskh Arabic", "IBM Plex Sans")
  } else if choice != none and choice.lang == "zh" {
    ("Noto Sans CJK SC", "IBM Plex Sans")
  } else {
    ("IBM Plex Sans", "Noto Sans")
  }
  let target(value) = text(font: target-font, lang: choice.lang, dir: if choice.rtl { rtl } else { ltr }, value)
  let groups = ((title: "Virtapiiri, jännite ja resistanssi", first: 0, last: 34), (title: "Teho, energia ja yksiköt", first: 34, last: data.terms.len()))
  for (j, group) in groups.enumerate() {
    if j > 0 { pagebreak() }
    heading(level: 2, numbering: none, outlined: false, [Sanasto – #label])
    if j > 0 {
      text(weight: "semibold", size: 10.5pt, group.title)
      v(3pt)
    }
    set text(size: 10.5pt)
    set par(leading: 0.3em, justify: false)
    let cells = ()
    for i in range(group.first, group.last) {
      let term = data.terms.at(i)
      cells.push(text(lang: "fi", term.fi))
      cells.push(text(lang: "en", term.en))
      if choice != none { cells.push(target(choice.terms.at(i))) }
    }
    let columns = if choice == none { (1fr, 1fr) } else { (1fr, 1fr, 1.25fr) }
    let alignment = if choice == none { left + horizon } else { (left + horizon, left + horizon, if choice.rtl { right + horizon } else { left + horizon }) }
    let headers = if choice == none { ([*Suomi*], [*English*]) } else { ([*Suomi*], [*English*], strong(target(choice.header))) }
    table(
      columns: columns,
      inset: (x: 4pt, y: 3.5pt),
      stroke: 0.5pt + gray,
      align: alignment,
      table.header(..headers),
      ..cells,
    )
  }
}
