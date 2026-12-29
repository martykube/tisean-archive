#!/bin/sh
# Paper Fig. 17: the maximal-Lyapunov-exponent statistic S(eps, m, t) for the breath data shows
# no linear increase. Same data as fig12_lazy.sh (raw, not noise-reduced). The paper gives no
# settings; the published curves start near S = -3 (radii about 0.04-0.07 in these units) and
# run to t = 10 s (20 samples at 2 Hz). Used: embedding 2-5, radii 0.04-0.07 (3 values),
# 20 steps, time window 20.
#   fig17_lyapk.sh SANTAFE_DIR OUTDIR BUILD...
set -e
here=$(cd "$(dirname "$0")" && pwd)
sf=$(cd "$1" && pwd); shift
out=$(mkdir -p "$1" && cd "$1" && pwd); shift
for b in "$@"; do
  d="$out/$(echo "$b" | tr ':/' '__')"
  mkdir -p "$d" && cd "$d"
  cat "$sf/b1.txt" "$sf/b2.txt" | awk 'NR >= 12750 && NR < 12750 + 2048 { printf "%.4f\n", $2 / 10000 }' > breath.dat
  "$here/run.sh" "$b" lyap_k -m2 -M5 -r0.04 -R0.07 -#3 -s20 -t20 -o breath.lyap breath.dat > /dev/null 2>&1
  echo "$b: $(sha256sum < breath.lyap | cut -c1-12) $(grep -c . breath.lyap) lines"
  cd - > /dev/null
done
