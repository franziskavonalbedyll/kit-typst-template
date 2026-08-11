 #import "@preview/nth:1.0.1": nth
 #import "@preview/showybox:2.0.4": *

#let format-date(date_, language: "en") = {
  if language == "de" {
    let months = (
      "Januar", "Februar", "März", "April", "Mai", "Juni", 
      "Juli", "August", "September", "Oktober", "November", "Dezember"
    )
    let month-name = months.at(date_.month() - 1)
    [#str(date_.day()). #month-name #date_.display("[year]")]
  } else {
    [#date_.display("[month repr:long] ") #nth(date_.day()) #date_.display(", [year]")]
  }
}


#let to-do(to-do-text) = {
  box(
    radius: 6pt,
    inset: 4pt,
    stroke: red,
  )[
    #text(size: 11pt, fill: red)[ 
      #to-do-text
    ]
  ]
}
