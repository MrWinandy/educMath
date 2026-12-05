#!/bin/sh
# Compile la documentation : d'abord les exemples complets de exemples/
# (leurs PDF sont inclus dans la documentation), puis educMath-doc.tex.
# Le paquet doit être installé (../install.sh) ou TEXINPUTS doit pointer vers le dépôt.
set -e
cd "$(dirname "$0")"
[ -n "$TEXINPUTS" ] || export TEXINPUTS="$(cd .. && pwd)//:"
(cd exemples && for f in *.tex; do latexmk -pdf -interaction=nonstopmode -halt-on-error "$f" >/dev/null; done)
latexmk -pdf -interaction=nonstopmode -halt-on-error educMath-doc.tex >/dev/null
echo "doc/educMath-doc.pdf OK"
