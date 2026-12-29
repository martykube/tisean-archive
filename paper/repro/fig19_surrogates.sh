#!/bin/sh
# Paper Fig. 19 (lower panel): the noise lazy removed from the breath data (fig12_lazy.sh),
# randomized with surrogates (same spectrum and distribution, default seed), added back to the
# cleaned data. If the noise were additive and independent of the signal, this would look like
# the original; the paper finds it "similar but still significantly different".
#   fig19_surrogates.sh FIG12_OUTDIR BUILD...   (run fig12_lazy.sh first; writes into its dirs)
set -e
here=$(cd "$(dirname "$0")" && pwd)
out=$(cd "$1" && pwd); shift
for b in "$@"; do
  d="$out/$(echo "$b" | tr ':/' '__')"
  cd "$d"
  paste breath.dat breath.lazy | awk '{ printf "%.6f\n", $1 - $2 }' > noise.dat
  "$here/run.sh" "$b" surrogates noise.dat > noise.surr 2> surrogates.err
  paste breath.lazy noise.surr | awk 'NF == 3 { printf "%.6f\n", $1 + $3 }' > clean_plus_surr.dat
  echo "$b: noise rms $(awk '{s+=$1*$1}END{printf "%.4f", sqrt(s/NR)}' noise.dat); surrogate $(sha256sum < noise.surr | cut -c1-12)"
  cd - > /dev/null
done
