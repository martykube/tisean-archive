"""TISEAN timeline for the archive README: the main line of releases, the branches that forked
from it, and which build to use for a paper by when its work was done. -> timeline.svg, timeline.png
Dates are from the TISEAN website's announcements, file dates in the release archives, Internet
Archive captures, and git history; see history/SOURCES in the release notes."""
import sys, matplotlib
matplotlib.use("Agg")
SIMPLE = "--simple" in sys.argv
import matplotlib.pyplot as plt
from matplotlib.patches import FancyBboxPatch

BLUE, ORANGE = "#257de0", "#f47230"
INK, INK2, GRID, SURF = "#191919", "#666666", "#e5e5e5", "#ffffff"
LIGHT, PALE = "#84b9f3", "#cce3fd"          # blue ramp steps 250 / 100
plt.rcParams.update({"font.family": "DejaVu Sans", "font.size": 10, "svg.fonttype": "none"})

def y(d):  # decimal year
    return d

fig, ax = plt.subplots(figsize=(12, 4.6 if SIMPLE else 6.2), dpi=150)
fig.patch.set_facecolor(SURF); ax.set_facecolor(SURF)
X0, X1 = 1998.5, 2027.5
ax.set_xlim(X0, X1); ax.set_ylim(-4.3, 1.6 if SIMPLE else 3.6); ax.axis("off")

# year grid
for yr in range(1999, 2028):
    ax.plot([yr, yr], [-3.75, 1.3 if SIMPLE else 3.2], color=GRID, lw=0.8, zorder=0)
    if yr % 2 == 1:
        ax.text(yr, -4.15, str(yr), ha="center", va="center", color=INK2, fontsize=9)

# --- main line -------------------------------------------------------------------------------
MAIN = 0.0
ax.plot([1999.3, 2026.95], [MAIN, MAIN], color=BLUE, lw=2.5, solid_capstyle="round", zorder=2)
ax.annotate("", xy=(2027.35, MAIN), xytext=(2026.9, MAIN),
            arrowprops=dict(arrowstyle="-|>", color=BLUE, lw=2.5), zorder=2)
ax.text(1998.6, MAIN + 0.85, "Main line", color=BLUE, fontsize=10.5, fontweight="bold", va="bottom")

events = [  # (date, label, above?, offset); 0.9-2.1 share one label
    (2007.14, "3.0.0\nFeb 2007", True, 0),
    (2007.18, "3.0.1\nMar 2007", False, 0),
    (2009.18, "false_nearest\npatch, Mar 2009", True, 0),
    (2015.3, "authors' fixes\nApr-Jul 2015", False, 0),
    (2026.6, "maintained\nversion, Aug 2026", False, 0),
]
for d in (1999.3, 1999.7, 2000.05, 2000.6, 2000.9):
    ax.plot(d, MAIN, "o", ms=8, mfc=BLUE, mec=SURF, mew=2, zorder=4)
ax.text(2000.1, MAIN - 0.32, "0.9, 1.0, 1.1, 2.0, 2.1\nApr 1999 - Nov 2000", ha="center", va="top", color=INK, fontsize=8.6, linespacing=1.1)
for d, lab, up, extra in events:
    ax.plot(d, MAIN, "o", ms=8, mfc=BLUE, mec=SURF, mew=2, zorder=4)
    yy = MAIN + (0.32 + extra if up else -0.32 - extra)
    ax.text(d, yy, lab, ha="center", va="bottom" if up else "top", color=INK, fontsize=8.6, linespacing=1.1)
# paper marker
ax.plot(1999.0, MAIN, "D", ms=6, mfc=SURF, mec=INK2, mew=1.5, zorder=4)
ax.text(1999.0, MAIN + 0.32, "paper, Chaos 1999", ha="left", va="bottom", color=INK2, fontsize=8)

# --- branches --------------------------------------------------------------------------------
def branch(start, end, level, label, rejoin=False, sub=None):
    yb = MAIN + level
    ax.plot([start, start + 0.35], [MAIN, yb], color=ORANGE, lw=2, zorder=1, solid_capstyle="round")
    ax.plot([start + 0.35, end], [yb, yb], color=ORANGE, lw=2, zorder=1, solid_capstyle="round")
    if rejoin:
        ax.plot([end, end + 0.3], [yb, MAIN], color=ORANGE, lw=2, zorder=1, solid_capstyle="round")
    ax.text(start + 0.5, yb + 0.12, label, color=INK, fontsize=8.6, va="bottom")
    if sub:
        ax.text(start + 0.5, yb - 0.12, sub, color=INK2, fontsize=7.8, va="top")

if not SIMPLE:
  branch(2013.0, 2026.25, 2.75, "hctsa's own copy, 2013-2026", rejoin=True,
         sub="what hctsa users ran; its fixes became the maintained version")
  branch(2015.0, 2020.5, 1.95, "packages: Homebrew, Gentoo, Arch (small patches)")
  branch(2015.4, 2016.2, 0.7, "Octave port, 2015")
  branch(2017.0, 2026.0, 1.2, "individual copies, 2017-2026")
  ax.text(1998.6, 2.75 + 0.42, "Branches", color=ORANGE, fontsize=10.5, fontweight="bold", va="bottom")

# --- which build for a paper -----------------------------------------------------------------
ax.text(1998.6, -1.55, "Work done in ... use", color=INK, fontsize=10.5, fontweight="bold", va="bottom")
bands = [  # start, end, label, fill, text color, status
    (1999.0, 2000.85, "0.9-2.0:\nname only", "#efefef", INK2),
    (2000.9, 2007.12, "2.1: on the TISEAN website\n(copies need the authors' consent)", "#efefef", INK2),
    (2007.16, 2015.25, "3.0.1, 2007 build: available now\n(from Mar 2009, false_nearest also with the patch)", BLUE, SURF),
    (2015.32, 2026.55, "3.0.1 or the authors' 2015 fixes: try both\n(hctsa users: hctsa's copy, planned)", LIGHT, INK),
    (2026.62, 2027.4, "main-\ntained", PALE, INK),
]
for s, e, lab, fill, tc in bands:
    ax.add_patch(FancyBboxPatch((s, -2.95), e - s, 1.15, boxstyle="round,pad=0,rounding_size=0.08",
                                fc=fill, ec=SURF, lw=2, zorder=2))
    ax.text((s + e) / 2, -2.375, lab, ha="center", va="center", color=tc, fontsize=8.4, linespacing=1.15, zorder=3)
ax.text(1998.6, -3.35, "Dark blue: a build you can download today. Light blue: build planned. Grey: not kept here.",
        color=INK2, fontsize=8.2, va="top")

ax.set_title("TISEAN, 1999 to today: which version did a paper use?", loc="left", color=INK, fontsize=13,
             fontweight="bold", pad=8)
fig.tight_layout()
name = "timeline-simple" if SIMPLE else "timeline"
fig.savefig(name + ".svg"); fig.savefig(name + ".png", dpi=150)
