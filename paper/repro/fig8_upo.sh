#!/bin/sh
# Paper Fig. 8: orbits of period six (or a sub-period) of the Hénon map from noisy data.
# Commands from the authors' own script for this figure, examples/upo.gnu:
#   henon -l1000 | makenoise -%10. | upo -p6 -m2 -v0.1 -n100
# Each build generates its own input, so the input itself is compared across builds too.
#   fig8_upo.sh OUTDIR BUILD...
set -e
here=$(cd "$(dirname "$0")" && pwd)
out=$1; shift
for b in "$@"; do
  d="$out/$(echo "$b" | tr ':/' '__')"
  mkdir -p "$d"
  (
    cd "$d"
    "$here/run.sh" "$b" henon -l1000 > henon.dat 2> henon.err
    "$here/run.sh" "$b" makenoise -%10. henon.dat > in.dat 2> makenoise.err
    "$here/run.sh" "$b" upo -p6 -m2 -v0.1 -n100 -o upo.out in.dat > upo.stdout 2> upo.err
    echo "$b: $(sha256sum < in.dat | cut -c1-12) input, $(grep -c 'period /' upo.out) orbits"
  )
done
