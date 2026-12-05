#!/bin/sh
# Install educMath so TeX finds it without TEXINPUTS, by linking this
# folder into a texmf tree. Run it again after moving the folder.
#
#   ./install.sh          -> your personal tree (TEXMFHOME, no sudo needed)
#   sudo ./install.sh local -> the machine-wide tree (TEXMFLOCAL)
set -e
here=$(cd "$(dirname "$0")" && pwd)
case "${1:-home}" in
	home)  tree=$(kpsewhich -var-value TEXMFHOME) ;;
	local) tree=$(kpsewhich -var-value TEXMFLOCAL) ;;
	*) echo "usage: $0 [home|local]"; exit 1 ;;
esac
dest="$tree/tex/latex/educMath"
if [ "$dest" = "$here" ]; then echo "educMath is already in $dest"; exit 0; fi
if [ -e "$dest" ] && [ ! -L "$dest" ]; then
	echo "$dest exists and is not a link: move it away first."; exit 1
fi
mkdir -p "$tree/tex/latex"
ln -sfn "$here" "$dest"
# TEXMFHOME is searched directly; other trees need their file database updated.
[ "${1:-home}" = local ] && mktexlsr "$tree" >/dev/null 2>&1 || true
echo "linked $dest -> $here"
kpsewhich educMath.sty
