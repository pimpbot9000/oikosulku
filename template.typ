#import "@preview/wrap-it:0.1.1"
#import "@preview/simple-plot:1.0.0": plot, scatter, line-plot

// Shared settings for the chapters and exercises included by main.typ.
#let book-settings = state("oikosulku-settings", (
  save_taxpayer_money: true,
  show_answers: false,
))
#let cols = 2
#let example_bg_color() = if book-settings.get().save_taxpayer_money { rgb("#fff") } else { rgb("#fcfeff") }

#let example_border_color = rgb("#4a90e2")
#let extra_border_color = rgb("#9bc4a6")
#let extra_color() = if book-settings.get().save_taxpayer_money { rgb("#f0faf3") } else {rgb("#d5f0dc")}
/*
#eef7ff – alkuperäinen
#f4faff – hieman vaaleampi
#f8fcff – hyvin lähellä valkoista
#fcfeff – lähes valkoinen, aavistus sinistä
*/
#let example-counter = counter("example")

#let oikosulku(body, save_taxpayer_money: true, show_answers: false) = {
    
  set page(
    paper: "a4",
    margin: (
      top: 2cm,
      bottom: 2cm,
      left: 3cm,
      right: 3cm,
    )
  )


  set page(
  header: context {
    
      align(right)[
        #text(size: 9pt)[
          sivu #counter(page).display()
        ]
      ]
    
  },

  footer: context {
    
      align(center)[
        #text(size: 9pt)[#counter(page).display()]
      ]
    }
  ,
  )

  set page()
  
  set text(
    //font: "Inter",
    font: "IBM Plex Sans",
    //font: "Roboto",
    size: 11pt,
    lang: "fi", weight: "regular"
  )

  set par(leading: 0.6em)
  
  /*set text(size: 10.5pt)
  set page(
  width: 19cm,
  height: 27cm,
  margin: (
    top: 1.5cm,
    bottom: 1.5cm,
    left: 2cm,
    right: 1.5cm,
  )
  )*/
  
 
  /*set text(size: 10.5pt)

  set page(
  paper: "a4",
  margin: (
    top: 3.35cm,
    bottom: 3.35cm,
    inside: 3.2cm,
    outside: 2.8cm,
  ),
  )*/

  set grid.vline(stroke: 0.4pt + luma(220))

  show columns.where(count: 2): it => block(
  width: 100%,
  inset: 0pt,
  above: 0.8em,
  below: 0.8em,
  fill: gradient.linear(
    (rgb("#ffffff00"), 0%),
    (rgb("#ffffff00"), 49.94%),
    (luma(220), 49.95%),
    (luma(220), 50.05%),
    (rgb("#ffffff00"), 50.06%),
    (rgb("#ffffff00"), 100%),
    angle: 0deg,
    relative: "self",
  ),
  it,
)
  
  show table: set align(center)
  set par(justify: true, linebreaks: "optimized",)
  
  show figure.caption: set align(left)
  show figure.caption: text.with(size: 9.5pt)
  
  set heading(numbering: "1.")

  // H2: pale cyan band, interrupted by a white inset for the heading.
  show heading.where(level: 2): it => context {
    let accent = rgb("#AFE0EC")
    set text(size: 13pt, weight: "bold", fill: rgb("#102F3A"))
    set par(justify: false)

    block(
      width: 100%,
      above: 1.3em,
      below: 0.6em,
      breakable: false,
      sticky: true,
      grid(
        columns: (8pt, auto, 1fr),
        column-gutter: 4pt,
        align: left + horizon,
        rect(width: 100%, height: 3pt, fill: accent, stroke: none),
        [
          #if it.numbering != none {
            counter(heading).display(it.numbering)
            h(0.3em)
          }#it.body
        ],
        rect(width: 100%, height: 3pt, fill: accent, stroke: none),
      ),
    )
  }

  // Numerointi muodossa luku.juokseva-numero
  set figure(
    numbering: (n) => context {
      let chapter = counter(heading).get().first()
      [#chapter.#n]
    }
  )
  
  
  
  // Nollaa kuvat ja taulukot aina uuden 1. tason otsikon alussa
  show heading.where(level: 1): it => {
    counter(figure.where(kind: image)).update(0)
    counter(figure.where(kind: table)).update(0)
  
    it
  }

  // nollaa example-counterin aina uuden level 1 headingin kohdalla.
  show heading.where(level: 1): it => {
    example-counter.update(0)
    it
  }
  
  show footnote.entry: it => {
  par(
    hanging-indent: 0.6em,
  )[
    #super[#it.note]
    #h(0.0em)
    #it.note.body
  ]
  }
  show math.equation: equation => {
    show regex("\d+\.\d+"): number => {
      show ".": { "," + h(0pt) }
      number
    }
  
    equation
  }
  book-settings.update((
    save_taxpayer_money: save_taxpayer_money,
    show_answers: show_answers,
  ))
  body
}

#let example-ref(optional: none, label) = context {
  let items = query(label)

  if items.len() == 0 {
    optional
  } else {
    let item = items.first()
    link(label)[#item.value]
  }
}

#let fig_num(label) = ref(label, supplement: [])

#let important_border_color = rgb("#4a90e2")
#let important-bg-color() = if book-settings.get().save_taxpayer_money {rgb("#fcfeff")} else {rgb("#EAF0F9")}

#let important(..args) = context {
  block.with(
    fill: important-bg-color(),
    stroke: (
      left: 0.5pt + rgb("#5BA9B8"),
      right: 1pt + rgb("#5BA9B8"),
      top: 0.5pt + rgb("#5BA9B8"),
      bottom: 1.5pt + rgb("#5BA9B8")
    ),
    radius: 1pt,
    inset: 10pt,
    width: 100%,
    //above: 1.5em,
    //below: 1.5em,
  )(..args)
}


#let extra(title: none, body) = context {
  set text(size:9.5pt)

  block(
    fill: extra_color(),
    stroke: (
      left: 0.5pt + extra_border_color,
      right: 1pt + extra_border_color,
      top: 0.5pt + extra_border_color,
      bottom: 1.5pt + extra_border_color,
    ),
    radius: 1pt,
    inset: 10pt,
    width: 100%,
    [*Extra! #title*
    
    #body],
  )
}


#let numbered-example(title: "", label: none, extra: false, body) = context {
  example-counter.step()


  let example_border_color = if extra { rgb("#9bc4a6") } else { example_border_color }
  align(center)[
    #box(width: 100%)[
      #block(
        fill: if extra { extra_color() } else { example_bg_color() },
        stroke: (
          left: 0.5pt + example_border_color,
          right: 1pt + example_border_color,
          top: 0.5pt + example_border_color,
          bottom: 1.5pt + example_border_color,
        ),
        inset: 10pt,
        radius: 1pt,
        width: 100%, height: auto
      )[
        #context{
          set align(left)
          let dot = if title == "" {} else [.]
          let chapter = counter(heading).get().first()
          let number = example-counter.get().first()
          let full-number = numbering("1.1", chapter, number)
          
          [
            *Esimerkki #full-number#dot #title*
            #v(-0.5em)
            #body

            #if label != none {
              [#metadata(full-number) #label]
            }
          ]

          
        }
      ]
    ]
  ]
}

#let pageref(label, optional: none) = context {
  let items = query(label)

  if items.len() == 0 {
    optional
  } else {
    counter(page).at(locate(label)).first()
  }
}

#let underlined(body) = {
  [
    #body
    #v(-1.0em)
    #line(
      length: 100%,
      stroke: 0.8pt + rgb("#5BA9B8"),
    )
    #v(-0.2em)]
}

#let desimal_comma(x) = str(x).replace(".", ",")

#let cplot(..args) = plot(

  style: (
    grid: (
      major: (
        stroke: luma(80) + 0.5pt,
      ),
      minor: (
        stroke: luma(200) + 0.5pt,
      ),
    ),
    axis: (
      stroke: 1pt,
    ),
  ),

  ..args,
)

#let enum_abc(space: true, ..items) = enum(
  numbering: "a)",
  spacing: if space { 1em } else { auto },
  ..items,
)

#let answer-line(length: 1cm) = box(
  baseline: 0.1em,
  line(length: length, stroke: 0.7pt),
)



#let answer(optional: none, body) = context {
  if book-settings.get().show_answers {
    text(fill: red)[#body]
  } else {optional}
}

// Evaluate inside context when selecting non-content values, such as plot colors.
#let a(default, answer) = if book-settings.get().show_answers {
    answer
  } else {default}

#let transparent = luma(0%,0%)

#let h2(body) = heading(
  level: 2,
  numbering: none,
  outlined: false,
  body,
)

#let l(length) = [#box[#line(length: length)] #h(0.0em) ]


