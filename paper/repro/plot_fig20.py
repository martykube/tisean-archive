"""Plot paper Fig. 20 next to the reproduction: data, a Fourier surrogate, an annealed
surrogate.  python plot_fig20.py FIG20_OUTDIR BUILD_SUBDIR PNG"""
import sys
from pathlib import Path
import numpy as np
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
import matplotlib.image as mpimg

out, sub, png = Path(sys.argv[1]), sys.argv[2], sys.argv[3]
here = Path(__file__).resolve().parent
d = out / sub
series = [("data (artefact at 200-220)", d / "ar.dat", "#c0392b"),
          ("Fourier surrogate (surrogates)", d / "fourier_2", "#27ae60"),
          ("annealed, artefact kept (randomize_auto_exp_random)", d / "anneal_2", "#2c3e8f")]
fig = plt.figure(figsize=(9, 4.2))
ax0 = fig.add_axes([0.0, 0.05, 0.36, 0.9])
ax0.imshow(mpimg.imread(here.parent.parent / "docs/chaospaper/img181.gif"))
ax0.axis("off"); ax0.set_title("published (1999)", fontsize=9)
for i, (label, f, c) in enumerate(series):
    ax = fig.add_axes([0.42, 0.68 - 0.29 * i, 0.56, 0.25])
    x = np.loadtxt(f, comments="#")
    ax.plot(np.arange(1, len(x) + 1), x, lw=0.5, color=c)
    ax.set_xlim(0, 2000); ax.set_ylim(-150, 150); ax.tick_params(labelsize=7)
    ax.set_title(label, fontsize=8, loc="left", pad=2)
    if i < 2:
        ax.set_xticklabels([])
fig.savefig(png, dpi=110)
