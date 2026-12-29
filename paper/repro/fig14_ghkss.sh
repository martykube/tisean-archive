#!/bin/sh
# Paper Fig. 14: ghkss noise reduction applied to pure Gaussian noise finds spurious structure.
# From the text: embedding 7, projection to 2 dimensions, 10 iterations; at least 50 neighbours
# as in the paper's NMR example (-k50; the default was 30 in 2.1, 50 in 3.0). Not given: the
# length (5000 here) and variance (1 here). Noise from makenoise -0 -g (Gaussian, fixed seed).
#   fig14_ghkss.sh OUTDIR BUILD...
set -e
here=$(cd "$(dirname "$0")" && pwd)
out=$(mkdir -p "$1" && cd "$1" && pwd); shift
for b in "$@"; do
  d="$out/$(echo "$b" | tr ':/' '__')"
  mkdir -p "$d" && cd "$d"
  case $b in *2.1*) M="-m7" ;; *) M="-m1,7" ;; esac
  "$here/run.sh" "$b" makenoise -0 -g -r1 -l5000 > noise.dat 2> /dev/null
  "$here/run.sh" "$b" ghkss $M -q2 -k50 -i10 -o noise.clean noise.dat > /dev/null 2> ghkss.err
  echo "$b: $(sha256sum < noise.dat | cut -c1-12) input; $(ls noise.clean* | tr '\n' ' ')"
  cd - > /dev/null
done
