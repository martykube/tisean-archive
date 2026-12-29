#!/bin/sh
# Rerun every reproduction in the paper with all five builds, network off, and make the figures.
#   run_all.sh OUTDIR [SANTAFE_DIR]
# Prints one summary line per build and figure; compare with README.md. Plots need Python with
# numpy and matplotlib (PYTHON, default python3). About 5 minutes on 16 cores.
set -e
here=$(cd "$(dirname "$0")" && pwd)
out=$1
data=${2:-$out/santa-fe-b}
py=${PYTHON:-python3}
builds="current tisean:2007 tisean:authors-2015 tisean:2.1 tisean:2.1-i386"
mkdir -p "$out"
"$here/fetch_data.sh" "$data"
echo "== Fig. 2, Henon";        "$here/fig2_fnn.sh" "$out/fig2" $builds
echo "== Fig. 2, Lorenz";       "$here/fig2_lorenz.sh" "$out/fig2_lorenz" current tisean:2007 tisean:authors-2015 tisean:2.1 tisean:2.1-i386
echo "== Fig. 8, upo";          "$here/fig8_upo.sh" "$out/fig8" $builds
echo "== Henon D2";             "$here/d2_henon.sh" "$out/d2" $builds
echo "== Fig. 12, lazy";        "$here/fig12_lazy.sh" "$data" "$out/breath" $builds
echo "== Fig. 14, ghkss";       "$here/fig14_ghkss.sh" "$out/fig14" $builds
echo "== Fig. 17, lyap_k";      "$here/fig17_lyapk.sh" "$data" "$out/fig17" $builds
echo "== Fig. 19, surrogates";  "$here/fig19_surrogates.sh" "$out/breath" $builds
echo "== Fig. 20, annealing";   "$here/fig20_annealing.sh" "$out/fig20" $builds
echo "== Fig. 21 (a), (b)";     "$here/fig21_surrogates.sh" "$out/fig21" $builds
echo "== exact Henon orbits";   "$py" "$here/henon_orbits.py"
echo "== plots"
"$py" "$here/plot_fig12.py" "$out/breath" current "$out/fig12.png"
"$py" "$here/plot_fig14.py" "$out/fig14" "$out/fig14.png"
"$py" "$here/plot_fig17.py" "$out/fig17/current/breath.lyap" "$out/fig17.png"
"$py" "$here/plot_fig19.py" "$out/breath" current "$out/fig19.png"
"$py" "$here/plot_fig20.py" "$out/fig20" current "$out/fig20.png"
"$py" "$here/plot_fig21.py" "$out/fig21" current "$out/fig21.png"
ls "$out"/*.png
