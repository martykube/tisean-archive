#!/bin/sh
# Paper Fig. 2, Lorenz curve: false nearest neighbours of the x coordinate of the Lorenz system.
# TISEAN's lorenz generator (3.0.1 on; 2.1 has none; 2.1 gets the data made by the first build
# given) at r 28, sigma 10, b 8/3, 10 samples per unit time, 5000 points; delay 1, escape
# factor 10. The paper gives none of these (scan in RESULTS.md). Delay 1 on purpose: before the
# authors' 2009 patch false_nearest ignored -d and always used delay 1 (bugs.sh shows it).
#   fig2_lorenz.sh OUTDIR BUILD...
set -e
here=$(cd "$(dirname "$0")" && pwd)
out=$(mkdir -p "$1" && cd "$1" && pwd); shift
first=
for b in "$@"; do
  d="$out/$(echo "$b" | tr ':/' '__')"
  mkdir -p "$d"
  cd "$d"
    case $b in
      *2.1*) cp "$first/lorenz.dat" .; M="-m1 -M5" ;;
      *) "$here/run.sh" "$b" lorenz -l5000 -f10 -o lorenz.dat > /dev/null 2>&1; M="-m1 -M1,5" ;;
    esac
    : "${first:=$PWD}"
    "$here/run.sh" "$b" false_nearest -c1 $M -d1 -f10 -o lorenz.fnn lorenz.dat > /dev/null 2>&1
    echo "$b: $(sha256sum < lorenz.dat | cut -c1-12) input; $(awk '{printf "%.3f ", $2}' lorenz.fnn)"
  cd - > /dev/null
done
