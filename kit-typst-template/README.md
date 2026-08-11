<!-- SPDX-License-Identifier: 0BSD -->
<!-- SPDX-FileCopyrightText: 2024 JohnnyJayJay -->
# SDQ templates for Typst

This is an adaptation of the Software Design and Quality (SDQ) group's [LaTeX templates](https://sdq.kastel.kit.edu/wiki/Dokumentvorlagen) for papers and theses. For KIT-themed slides, there already is a [pretty good Typst template](https://github.com/freundTech/kit-slides-typst).

I have used this template for my own thesis, but it is not as comprehensive as the LaTeX one yet. Some things may be missing or not look perfect. I invite you to contribute improvements if you choose to use Typst and this template.

## Usage

The easiest way to include the template is to simply copy `sdq.typ` into your Typst project, and then use it in your main document like so:

``` typst
#import "sdq.typ"

#show: sdq.sdq-thesis.with(
  // parameters
)

// your document content...
```

### Parameters

| Parameter             | type             | Description                                                                                   |
|:----------------------|:-----------------|:----------------------------------------------------------------------------------------------|
| `title`               | content          | Title of the thesis                                                                           |
| `thesis-type`         | content          | A string like "Master's thesis"                                                               |
| `lang`                | string           | Only two options: `de` or `en`. This impacts some of the template text.                       |
| `region`              | string           | To specify a language region. E.g. `GB` for British English                                   |
| `english-abstract`    | content          | Abstract in English                                                                           |
| `german-abstract`     | content          | Abstract in German                                                                            |
| `author`              | content          | Your name                                                                                     |
| `grouplogo`           | file path        | Currently not used. The plan is to display the given logo in the top right of the title page. |
| `institute`           | content          | The institute you're submitting this to (probably KASTEL if you use this template)            |
| `reviewers`           | array of strings | Up to two reviewers, e.g. `("Prof. A", "Prof. B")`                                            |
| `advisors`            | array of strings | Up to two advisors, e.g. `("C, M.Sc.", "D, PhD")`                                             |
| `start-date`          | datetime         | When the official time period for the thesis begins                                           |
| `end-date`            | datetime         | When the official time period for the thesis ends                                             |
| `include-declaration` | bool             | Should a page with the declaration of independent research be included?                       |
| `declaration-date`    | datetime         | When you sign the declaration                                                                 |
| `declaration-city`    | content          | Where you sign the declaration                                                                |


### Optional helper functions

For my thesis I wrote some helper functions that you may find useful too. They're in `thesis-utils.typ` and include the following:

- `definition(type: string, title: string, content)` is a numbered definition, theorem, lemma or corollary. It can be used like this: `#definition(type: "Theorem", title: "The square of the circle", [ ... ])`
- `example(title: string, content)` is a numbered example (it's put in a box with light blue background to separate it from the rest of the text)
- `proof(content)` can be put into the content of `definition`s.

Feel free to amend this library of functions with your own stuff.

### Modified IEEE Citation style

As of the time of writing, the standard citation style format for IEEE that is used by Typst doesn't start abbreviating/cutting off author names with _et al._ until 7 authors, while we usually want that to start happening at _3_ authors (see [typst/hayagriva#164](https://github.com/typst/hayagriva/issues/164)). Luckily this is an easy fix. I have copied the official [CSL file](https://github.com/citation-style-language/styles/blob/master/ieee.csl) from the [Citation Style Language project](https://citationstyles.org/) and modified `et-al-min` to be `3`. You can find the modified version [in this repository](./ieee-modified.csl) as well.

To use it for inline citations, simply add the modified csl to your project and add the following at the beginning of your document:

``` typst
#set cite(style: "ieee-modified.csl")
```

For the bibliography, you can keep using `#bibliography(style: "ieee", ...)` to display up to 7 author names there.

## Licensing

- The KIT logos may only be used according to the [usage guidelines](https://www.sts.kit.edu/english/5622.php).
- `ieee-modified.csl` is licensed under [CC-BY-SA 3.0](./LICENSES/CC-BY-SA-3.0.txt)
- `sdq.typ` and `thesis-utils.typ` (defining the functions) are licensed under [ISC](./LICENSES/ISC.txt).
- `template.typ` (the thing you will edit for your own thesis) is licensed under [Zero-Clause BSD](./LICENSES/0BSD.txt) (public domain equivalent).
