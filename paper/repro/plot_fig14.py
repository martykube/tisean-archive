"""Plot paper Fig. 14 next to each build's result: delay plots of the noise and of ghkss output.
   python plot_fig14.py OUTDIR (the folder fig14_ghkss.sh wrote) PNG"""
import sys
from pathlib import Path
import numpy as np
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
import matplotlib.image as mpimg

out, png = Path(sys.argv[1]), sys.argv[2]
builds = [("tisean_2.1-i386", "2.1, i386 (2000)"), ("tisean_2.1", "2.1, x86-64"),
          ("tisean_2007", "3.0.1 (2007)"), ("tisean_authors-2015", "authors 2015"),
          ("current", "current")]
builds = [(d, t) for d, t in builds if (out / d).is_dir()]
fig, ax = plt.subplots(2, len(builds) + 1, figsize=(2.6 * (len(builds) + 1), 5.4))
here = Path(__file__).resolve().parent
ax[0, 0].imshow(mpimg.imread(here.parent.parent / "docs/chaospaper/img99.gif"))
ax[0, 0].set_title("published (1999)", fontsize=9)
for a in ax[:, 0]:
    a.axis("off")
for j, (d, t) in enumerate(builds, 1):
    for i, f in enumerate(["noise.dat", "noise.clean.10"]):
        x = np.loadtxt(out / d / f, usecols=0)
        a = ax[i, j]
        a.plot(x[:-1], x[1:], ",", color="#c0392b")
        a.set_xlim(-2, 2); a.set_ylim(-2, 2); a.set_aspect("equal")
        a.axhline(0, lw=0.4, ls=":", color="k"); a.axvline(0, lw=0.4, ls=":", color="k")
        a.tick_params(labelsize=7)
        if i == 0:
            a.set_title(t, fontsize=9)
ax[0, 1].set_ylabel("noise", fontsize=8); ax[1, 1].set_ylabel("after ghkss, 10 iterations", fontsize=8)
fig.tight_layout()
fig.savefig(png, dpi=110)
