// memo.typ — Pandoc template for a legal office memorandum.
//
// Build:
//   pandoc example-memo.md -o example-memo.pdf --pdf-engine=typst --template=memo.typ
//
// Header metadata keys in the Markdown YAML block:
//   title     optional document title; defaults to MEMORANDUM
//   to        recipient
//   from      author
//   date      date
//   matter    optional matter/file number
//   re        subject line
//   cc        optional recipient(s); a string or a YAML list
//   privilege optional confidentiality legend above the title

#set page(
  paper: "us-letter",
  margin: (x: 1in, y: 1in),
  numbering: "1",
)

#set text(
  font: "Libertinus Serif",
  size: 12pt,
  lang: "en",
)

#set par(
  justify: false,
  leading: 0.72em,
  spacing: 1.05em,
)

// Harvard outline numbering below the top level: I., A., 1., a., i.
#set heading(numbering: "I.A.1.a.i.")

#let harvard-pattern(level) = {
  let patterns = ("I.", "A.", "1.", "a.", "i.")
  let index = level - 2
  if index < patterns.len() {
    patterns.at(index)
  } else {
    "1."
  }
}

#show heading: it => {
  if it.level == 1 {
    block(
      width: 100%,
      above: 1.7em,
      below: 1.0em,
      align(center)[
        #set text(weight: "bold")
        #upper(it.body)
      ],
    )
  } else {
    let nums = counter(heading).at(it.location())
    let n = nums.at(it.level - 1)
    let prefix = numbering(harvard-pattern(it.level), n)
    let indent = (it.level - 2) * 0.5in

    block(
      width: 100%,
      inset: (left: indent),
      above: if it.level == 2 { 1.3em } else { 1.1em },
      below: if it.level == 2 { 0.65em } else { 0.55em },
      grid(
        columns: (auto, 1fr),
        column-gutter: 0.6em,
        align: (left, left),
        [#prefix],
        [#it.body],
      ),
    )
  }
}

$if(privilege)$
#align(center)[
  #text(size: 10pt, weight: "bold")[$privilege$]
]
#v(0.55em)
$endif$

#align(center)[
  #text(
    size: 14pt,
    weight: "bold",
    tracking: 0.08em,
    upper[$if(title)$$title$$else$MEMORANDUM$endif$],
  )
]

#v(0.5em)
#line(length: 100%, stroke: 0.6pt)
#v(0.35em)

#grid(
  columns: (auto, 1fr),
  column-gutter: 1em,
  row-gutter: 0.55em,
  align: (left, left),
$if(to)$
  [*TO:*], [$to$],
$endif$
$if(from)$
  [*FROM:*], [$from$],
$endif$
$if(date)$
  [*DATE:*], [$date$],
$endif$
$if(matter)$
  [*MATTER:*], [$matter$],
$endif$
$if(re)$
  [*RE:*], [$re$],
$endif$
$if(cc)$
  [*CC:*], [$for(cc)$$cc$$sep$; $endfor$],
$endif$
)

#v(0.35em)
#line(length: 100%, stroke: 0.6pt)
#v(1.0em)

$body$
