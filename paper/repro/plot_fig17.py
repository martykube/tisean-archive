"""Plot paper Fig. 17 next to the reproduction: S(eps, m, t) of lyap_k for the breath data.
   python plot_fig17.py LYAPFILE PNG"""
import sys
from pathlib import Path
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
import matplotlib.image as mpimg

blocks, cur = [], None
for line in open(sys.argv[1]):
    if line.startswith("#"):
        cur = (line.strip(), [], []); blocks.append(cur)
    elif line.strip() and cur:
        t, s = line.split()[:2]; cur[1].append(int(t) * 0.5); cur[2].append(float(s))
here = Path(__file__).resolve().parent
fig, ax = plt.subplots(1, 2, figsize=(9, 3.2))
ax[0].imshow(mpimg.imread(here.parent.parent / "docs/chaospaper/img118.gif")); ax[0].axis("off")
ax[0].set_title("published (1999)", fontsize=9)
for _, t, s in blocks:
    ax[1].plot(t, s, color="#c0392b", lw=1)
ax[1].set_xlim(0, 10); ax[1].set_ylim(-4.5, 0)
ax[1].set_xlabel("t [s]"); ax[1].set_ylabel("S(eps, m, t)")
ax[1].set_title("reproduction: lyap_k, m = 2-5, eps = 0.04-0.07", fontsize=9)
fig.tight_layout(); fig.savefig(sys.argv[2], dpi=110)
