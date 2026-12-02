#!/bin/sh
# Isolated XeLaTeX build; never builds or overwrites the English resume.
set -eu
cd "$(dirname "$0")"
build_dir=$(mktemp -d "${TMPDIR:-/tmp}/software-resume-zh.XXXXXX")
trap 'rm -rf "$build_dir"' EXIT HUP INT TERM
latexmk -xelatex -interaction=nonstopmode -halt-on-error -file-line-error \
  -outdir="$build_dir" -jobname=Yu_Jui_Liang_Resume_zh-TW resume-zh.tex
if grep -E 'Missing character:|Overfull \\[hv]box' "$build_dir/Yu_Jui_Liang_Resume_zh-TW.log"; then
  echo 'Build rejected: missing glyphs or overflowing content.' >&2
  exit 1
fi
pdfinfo "$build_dir/Yu_Jui_Liang_Resume_zh-TW.pdf" | grep -Eq '^Pages:[[:space:]]+1$'
cp "$build_dir/Yu_Jui_Liang_Resume_zh-TW.pdf" Yu_Jui_Liang_Resume_zh-TW.pdf
