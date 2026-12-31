#!/bin/sh
# Paper Fig. 20 and its test: a rescaled linear Gaussian process with an artefact (samples
# 200-220) is wrongly rejected as linear when tested against Fourier-based surrogates, but not
# against annealed surrogates that keep the artefact fixed (randomize_auto_exp_random -X).
# Paper: same distribution and autocorrelation lags 1..25; "rejected at the 95% level of
# significance using nonlinear prediction errors". Not given: the test's settings. Used: 99
# surrogates of each kind (p resolved to 0.01; the article reports these), statistic = one-step error of
# predict (locally constant, m 3, delay 1, radius 0.25 standard deviations); p = (k + 1) / 100,
# where k surrogates have an error at most the data's. Annealing stops at cost 1e-5 (-C), run in
# parallel. Seeds: the first 99 non-squares. surrogates seeds SLATEC's RAND with sqrt(-I), and
# RAND keeps only the fractional part, so every perfect square (1, 4, 9, ...) gives the same
# surrogate.
#   fig20_annealing.sh OUTDIR BUILD...
set -e
# NSURR surrogates of each kind (default 99; NSURR=19 for a quick run); seeds are the first NSURR non-squares.
n=${NSURR:-99}
seeds=$(awk -v n="$n" 'BEGIN { for (i = 2; c < n; i++) { r = int(sqrt(i) + 0.5); if (r * r != i) { printf "%d ", i; c++ } } }')
here=$(cd "$(dirname "$0")" && pwd)
out=$1; shift
for b in "$@"; do
  d="$out/$(echo "$b" | tr ':/' '__')"
  mkdir -p "$d"
  (
    cd "$d"
    python3 -I "$here/fig20_data.py" > ar.dat
    for i in $seeds; do
      "$here/run.sh" "$b" surrogates -I$i -o fourier_$i ar.dat > /dev/null 2> fourier_$i.err
    done
    for i in $seeds; do
      "$here/run.sh" "$b" randomize_auto_exp_random -D25 -X exclude.dat -C1e-5 -I$i -V0 \
        -o anneal_$i ar.dat > /dev/null 2> anneal_$i.err &
      [ $(jobs -p | wc -l) -lt 16 ] || wait
    done
    wait
    err() { "$here/run.sh" "$b" predict -m3 -d1 -v0.25 -s1 -o pred.tmp "$1" 2>&1 | \
            awk '$1=="err:" {print $2}'; rm -f pred.tmp; }
    e0=$(err ar.dat)
    : > errors.txt
    for i in $seeds; do echo "fourier fourier_$i $(err fourier_$i)" >> errors.txt; done
    for i in $seeds; do echo "anneal anneal_$i $(err anneal_$i)" >> errors.txt; done
    echo "data ar.dat $e0" >> errors.txt
    if awk 'NF != 3 {bad=1} END {exit !bad}' errors.txt; then echo "$b: missing prediction error" >&2; exit 1; fi
    fl=$(awk -v e="$e0" '$1=="fourier" && $3<=e' errors.txt | wc -l)
    al=$(awk -v e="$e0" '$1=="anneal" && $3<=e' errors.txt | wc -l)
    echo "$b: data error $e0; surrogates with error <= data: Fourier $fl/$n, annealed $al/$n"
  )
done
