#!/bin/sh
# Correlation dimension of the Hénon map (accepted value about 1.21; the book and the Sydney
# group's worked example use it). Same commands as that worked example:
#   henon -l10000 | d2 -d1 -M1,4 -t20 | av-d2 -a2, mean local slope for embedding 2-4 over
#   length scales 0.003-0.03.
#   d2_henon.sh OUTDIR BUILD...
set -e
here=$(cd "$(dirname "$0")" && pwd)
out=$(mkdir -p "$1" && cd "$1" && pwd); shift
for b in "$@"; do
  d="$out/$(echo "$b" | tr ':/' '__')"
  mkdir -p "$d" && cd "$d"
  "$here/run.sh" "$b" henon -l10000 > henon.dat 2> /dev/null
  "$here/run.sh" "$b" d2 -d1 -M1,4 -t20 -o henon.d2 henon.dat > /dev/null 2>&1
  "$here/run.sh" "$b" av-d2 -a2 henon.d2.d2 > henon.av 2> /dev/null
  est=$(awk 'NF == 0 { block++; next } block >= 1 && block <= 3 && $1 >= 0.003 && $1 <= 0.03 { s += $2; n++ }
       END { if (n) printf "%.3f", s / n; else printf "none" }' henon.av)
  echo "$b: $(sha256sum < henon.dat | cut -c1-12) input; D2 = $est; c2 sums $(sha256sum < henon.d2.c2 | cut -c1-12)"
  cd - > /dev/null
done
