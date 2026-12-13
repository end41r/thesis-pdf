# PLAI Thesis Template

This repository contains the thesis template extracted from the [PLAITeX
repository](https://github.com/lmu-plai/plaitex). Seminar and presentation
materials have been left out.

## Files

- `thesis.tex` is the example thesis document.
- `plai.cls` defines the PLAI document class.
- `bibliography.bib` contains the example references.
- `images/` contains the images referenced by the example.

## Build

Install a LaTeX distribution with the packages required by `plai.cls` and
`thesis.tex`, then run:

```sh
latexmk -pdf thesis.tex
```

Replace the example title, author details, text, references, and images with
your thesis content.
