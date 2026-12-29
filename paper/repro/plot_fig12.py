"""Plot paper Fig. 12 next to the reproduction: delay plots of the breath data before and after
nrlazy. python plot_fig12.py OUTDIR (from fig12_nrlazy.sh) BUILD_SUBDIR PNG"""
import sys
from pathlib import Path
import numpy as np
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
import matplotlib.image as mpimg

out, sub, png = Path(sys.argv[1]), sys.argv[2], sys.argv[3]
here = Path(__file__).resolve().parent
fig, ax = plt.subplots(2, 2, figsize=(6.4, 6.4), gridspec_kw={"width_ratios": [1, 1.4]})
img = mpimg.imread(here.parent.parent / "docs/chaospaper/img77.gif")
h = img.shape[0] // 2
ax[0, 0].imshow(img[:h]); ax[1, 0].imshow(img[h:])
ax[0, 0].set_title("published (1999)", fontsize=9)
for a in ax[:, 0]:
    a.axis("off")
for i, f in enumerate(["breath.dat", "breath.lazy"]):
    x = np.loadtxt(out / sub / f, usecols=0)
    a = ax[i, 1]
    a.plot(x[:-1], x[1:], ".", ms=1.2, color="#c0392b")
    a.set_xlim(-0.2, 1.4); a.set_ylim(-0.2, 1.4); a.set_aspect("equal")
    a.set_xlabel("x(t - 0.5 s)", fontsize=8); a.set_ylabel("x(t)", fontsize=8)
    a.tick_params(labelsize=7)
ax[0, 1].set_title(f"reproduction ({sub}): data, after lazy, 3 iterations", fontsize=8)
fig.tight_layout()
fig.savefig(png, dpi=110)
