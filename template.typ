#let accent = rgb("#5D81A3")
#let muted = rgb("#5D5D5D")

#let icon(codepoint) = text(font: "Symbols Nerd Font", weight: "regular", codepoint)

#let cv(
  forename: "",
  surname: "",
  phone: "",
  email: "",
  website: "",
  github: "",
  body,
) = {
  let name = forename + " " + surname

  set document(title: name + " - CV", author: name)
  set page(
    paper: "a4",
    margin: 1cm,
    footer: {
      set align(center)
      set text(size: 8pt)
      context counter(page).display("1 / 1", both: true)
    },
  )
  set text(font: "Source Sans 3", weight: "light", size: 10pt, lang: "en", region: "GB")
  set par(leading: 0.3em, spacing: 0.3em)

  show heading: set text(weight: "semibold")
  show heading.where(level: 1): set text(size: 13pt)
  show heading.where(level: 1): set block(above: 16pt, below: 7.8pt)
  show heading.where(level: 1): it => block[
    #it.body #h(0.25em) #box(width: 1fr, line(length: 100%, stroke: 0.5pt))
  ]
  show heading.where(level: 2): set text(size: 10pt)

  set list(spacing: 0.5em)
  show list: set block(above: 0.8em)
  show terms: it => grid(
    columns: (15%, 1fr),
    column-gutter: 1em,
    row-gutter: 0.3em,
    align: (right, left),
    ..it.children.map(item => (strong(item.term), item.description)).flatten(),
  )

  block(below: 2.4em, grid(
    columns: (1fr, auto),
    align: (left + bottom, right + bottom),
    text(size: 44pt)[#text(fill: accent, forename) #text(weight: "bold", surname)],
    {
      set text(size: 9pt)
      stack(
        spacing: 0.3em,
        [#icon("\u{F095}") #link("tel:" + phone, phone)],
        [#icon("\u{F0E0}") #link("mailto:" + email, email)],
        [#icon("\u{F007}") #link("https://" + website, website)],
        [#icon("\u{EB00}") #link("https://github.com/" + github)[github.com/#github]],
      )
    },
  ))

  body
}

#let summary(body) = {
  heading(level: 1)[Summary]
  par(justify: true, body)
}

#let entry(title, place, date, columns: (2fr, 1fr, 1fr)) = block(breakable: false, grid(
  columns: columns,
  align: (left, left, right),
  heading(level: 2, title),
  text(fill: muted, emph(place)),
  text(fill: accent, emph(date)),
))

#let job(title: none, company: none, dates: none, body) = block(below: 1.3em, breakable: false, {
  entry(title, company, dates, columns: (1fr, 1fr, 1fr))
  block(above: 0.8em, body)
})

#let project(title, url, body) = block(below: 0.8em, breakable: false, {
  grid(
    columns: (1fr, auto),
    heading(level: 2, title),
    text(fill: accent, emph(link("https://" + url, url))),
  )
  block(above: 0.5em, body)
})
