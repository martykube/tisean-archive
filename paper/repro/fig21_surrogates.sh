#!/bin/sh
# Paper Fig. 21, panels (a) and (b): 500 iterates of the Hénon map and a surrogate with the same
# spectrum and distribution (surrogates). Panels (c)-(f) need randomize_generic_exp_random with
# a user-written cost function; the package ships it as a template, not a program.
# Check: rms of the Hénon map's one-step residual x(n+1) - 1 + 1.4 x(n)^2 - 0.3 x(n-1), about
# zero for the data, of order one for the surrogate. Seed 2 (seeds that are perfect squares all
# give the same surrogate, see fig20_annealing.sh).
#   fig21_surrogates.sh OUTDIR BUILD...
set -e
here=$(cd "$(dirname "$0")" && pwd)
out=$1; shift
for b in "$@"; do
  d="$out/$(echo "$b" | tr ':/' '__')"
  mkdir -p "$d"
  (
    cd "$d"
    "$here/run.sh" "$b" henon -l500 > henon.dat 2> /dev/null
    "$here/run.sh" "$b" surrogates -I2 -o henon.surr henon.dat > /dev/null 2>&1
    res() { awk 'NF { x[++n] = $1 } END { for (i = 3; i <= n; i++) { r = x[i] - 1 + 1.4 * x[i-1]^2 - 0.3 * x[i-2]; s += r * r }; printf "%.4f", sqrt(s / (n - 2)) }' "$1"; }
    echo "$b: Hénon residual rms, data $(res henon.dat), surrogate $(res henon.surr)"
  )
done
