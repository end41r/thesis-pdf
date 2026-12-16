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

Install a LaTeX distribution with `pdflatex` and `bibtex`, plus the packages
required by `plai.cls` and `thesis.tex`. Install `texcount` for word-count
statistics. Then run the build script from the repository root:

```sh
./thesis-pdf/build.sh
```

The script writes intermediate files to `_build/`, places the finished
`thesis.pdf` beside the script, and prints Texcount statistics in brief
character-count and word-count formats when `texcount` is available.

Replace the example title, author details, text, references, and images with
your thesis content.
