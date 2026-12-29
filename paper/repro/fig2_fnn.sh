#!/bin/sh
# Paper Fig. 2: fraction of false nearest neighbours against embedding dimension, for the Hénon
# map with and without 10 % noise (the Lorenz curve is separate: 2.1 has no Lorenz generator).
# The paper does not give the settings. Length 1000 and escape factor 10 (the 2.1 default; the
# authors' upo demo also uses 1000 points) match it; see the scan in RESULTS.md. Delay 1,
# Theiler window 0. Escape factor 2 (the 3.0 default) is also run.
#   fig2_fnn.sh OUTDIR BUILD...
set -e
here=$(cd "$(dirname "$0")" && pwd)
out=$1; shift
for b in "$@"; do
  d="$out/$(echo "$b" | tr ':/' '__')"
  mkdir -p "$d"
  (
    cd "$d"
    case $b in *2.1*) M="-m1 -M5" ;; *) M="-m1 -M1,5" ;; esac
    "$here/run.sh" "$b" henon -l1000 > henon.dat 2> /dev/null
    # the paper's text says Gaussian noise (-g); makenoise's default, uniform, is run too
    "$here/run.sh" "$b" makenoise -g -%10. henon.dat > noisy.dat 2> /dev/null
    "$here/run.sh" "$b" makenoise -%10. henon.dat > uniform.dat 2> /dev/null
    for f in 10 2; do
      for s in henon noisy uniform; do
        "$here/run.sh" "$b" false_nearest $M -d1 -f$f -o $s.f$f.fnn $s.dat > /dev/null 2>&1
      done
    done
    fr() { awk '{printf "%.3f ", $2}' "$1"; }
    echo "$b: f10 clean $(fr henon.f10.fnn)| Gaussian $(fr noisy.f10.fnn)| f2 clean $(fr henon.f2.fnn)"
  )
done
