#!/bin/sh
# Paper Fig. 12: simple nonlinear noise reduction of the human breath data, with lazy (the
# program the paper names; after each iteration lazy sets the radius to the rms correction, so
# the caption's "starting with neighborhoods of size 0.4" is -r0.4).
# Data: Santa Fe competition set B (PhysioNet santa-fe 1.0.0, b1.txt then b2.txt), air-flow
# channel (column 2), the 2048 values from the 12750th on: the book's shorter segment
# (Kantz & Schreiber, 2nd ed., Appendix B.5), divided by 10000 (the paper's axes; not stated).
# From the caption: 3 iterations, first radius 0.4 units, embedding 7, delay 1 (lazy always
# uses delay 1).
#   fig12_nrlazy.sh SANTAFE_DIR OUTDIR BUILD...
set -e
here=$(cd "$(dirname "$0")" && pwd)
sf=$(cd "$1" && pwd); shift
out=$(mkdir -p "$1" && cd "$1" && pwd); shift
for b in "$@"; do
  d="$out/$(echo "$b" | tr ':/' '__')"
  mkdir -p "$d" && cd "$d"
  cat "$sf/b1.txt" "$sf/b2.txt" | awk 'NR >= 12750 && NR < 12750 + 2048 { printf "%.4f\n", $2 / 10000 }' > breath.dat
  "$here/run.sh" "$b" lazy -m7 -r0.4 -i3 breath.dat > breath.lazy 2> lazy.err
  echo "$b: $(sha256sum < breath.lazy | cut -c1-12) $(grep -i diameter lazy.err | awk '{print $NF}' | tr '\n' ' ')"
  cd - > /dev/null
done
