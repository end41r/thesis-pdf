#!/bin/sh
set -eu

cd "$(dirname "$0")"
mkdir -p _build


pdflatex -output-directory=_build -interaction=nonstopmode -halt-on-error thesis.tex
(cd _build && BIBINPUTS="..:${BIBINPUTS:-}" bibtex thesis)
pdflatex -output-directory=_build -interaction=nonstopmode -halt-on-error thesis.tex
pdflatex -output-directory=_build -interaction=nonstopmode -halt-on-error thesis.tex
texcount -inc -brief -char thesis.tex
texcount -inc -brief thesis.tex
mv _build/thesis.pdf thesis.pdf

open thesis.pdf