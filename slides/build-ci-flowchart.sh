#!/usr/bin/env bash
# Compile ci-flowchart.tex and split it into one SVG per build step.
# Keep this script and ci-flowchart.tex together in the slides directory.
# Output (the multi-page PDF and the SVGs) goes into $outdir inside that directory.
set -euo pipefail

cd "$(dirname "$0")"

name=ci-flowchart
outdir=img/ci-flowchart   # change this to put the files somewhere else

mkdir -p "$outdir"
pdflatex -interaction=nonstopmode -halt-on-error \
  -output-directory="$outdir" "$name.tex" > /dev/null

pages=$(pdfinfo "$outdir/$name.pdf" | awk '/^Pages:/ {print $2}')
for ((i = 1; i <= pages; i++)); do
  pdftocairo -svg -f "$i" -l "$i" "$outdir/$name.pdf" "$outdir/$name-$i.svg"
done

rm -f "$outdir/$name.aux" "$outdir/$name.log"
echo "Made $pages SVGs in $outdir/"
