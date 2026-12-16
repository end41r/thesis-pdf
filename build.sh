#!/bin/sh
set -eu

cd "$(dirname "$0")"
mkdir -p _build

if command -v texcount >/dev/null 2>&1; then
    printf '\nTexcount (-brief -char):\n'
    texcount -inc -brief -char thesis.tex
    printf '\nTexcount (-brief):\n'
    texcount -inc -brief thesis.tex
else
    printf 'texcount not found; skipping word-count statistics.\n' >&2
fi

pdflatex -output-directory=_build -interaction=nonstopmode -halt-on-error thesis.tex
(cd _build && BIBINPUTS="..:${BIBINPUTS:-}" bibtex thesis)
pdflatex -output-directory=_build -interaction=nonstopmode -halt-on-error thesis.tex
pdflatex -output-directory=_build -interaction=nonstopmode -halt-on-error thesis.tex

mv _build/thesis.pdf thesis.pdf
