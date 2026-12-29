"""Plot paper Fig. 21 (a), (b) next to the reproduction: delay plots of 500 Hénon iterates and
of a surrogate.  python plot_fig21.py FIG21_OUTDIR BUILD_SUBDIR PNG"""
import sys
from pathlib import Path
import numpy as np
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
import matplotlib.image as mpimg

out, sub, png = Path(sys.argv[1]), sys.argv[2], sys.argv[3]
here = Path(__file__).resolve().parent
img = mpimg.imread(here.parent.parent / "docs/chaospaper/img182.gif")
fig, ax = plt.subplots(1, 3, figsize=(9, 3.1), gridspec_kw={"width_ratios": [1.15, 1, 1]})
ax[0].imshow(img[: img.shape[0] // 3]); ax[0].axis("off"); ax[0].set_title("published (a), (b)", fontsize=9)
for a, f, t in [(ax[1], "henon.dat", "(a) 500 Hénon iterates"), (ax[2], "henon.surr", "(b) surrogate")]:
    x = np.loadtxt(out / sub / f)
    a.plot(x[:-1], x[1:], ".", ms=2, color="#c0392b")
    a.set_xlim(-1.5, 1.5); a.set_ylim(-1.5, 1.5); a.set_aspect("equal"); a.tick_params(labelsize=7)
    a.set_title(f"{t} ({sub})", fontsize=8)
fig.tight_layout(); fig.savefig(png, dpi=110)
