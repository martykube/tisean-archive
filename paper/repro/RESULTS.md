# Reproduction results (working notes)

Builds: `tisean:2.1` (2000 source, gcc/g77 on Debian etch, x86-64), `tisean:2.1-i386` (2000
source, gcc/g77 2.95 on Debian potato, 32-bit, x87 floating point), `tisean:2007` (3.0.1 as
built in 2007), `tisean:authors-2015`, `current` (maintained version, local build; to be pinned).
All run network off. Scripts in this folder; outputs regenerate in seconds.

## Fig. 8: unstable periodic orbits of the Hénon map from noisy data (upo) — REPRODUCED

Commands from the authors' script for the figure (examples/upo.gnu):
`henon -l1000 | makenoise -%10. | upo -p6 -m2 -v0.1 -n100`.

- Same input data in every 64-bit build (sha256 7b30bfb3001f...); the i386 build's differs
  (x87 extended precision in the Hénon iteration).
- 64-bit builds 2.1, 2007, 2015, current: identical orbits, accuracies and stabilities to every
  printed digit (g77 drops one trailing zero). 26 years, same answer.
- i386: different input, same four orbits.
- Found orbits vs exact orbits (henon_orbits.py, a = 1.4, b = 0.3):

| Orbit | Exact | upo (64-bit builds) | upo (i386) |
|---|---|---|---|
| fixed point | 0.6314 | 0.6377 | 0.6337 |
| period 2 | 0.9758, -0.4758 | 0.9645, -0.4951 | 0.9783, -0.4904 |
| period 6 (a) | 1.0701 -0.7278 0.5795 0.3115 1.0381 -0.4152 | 1.0821 -0.7228 0.5726 0.2626 1.0223 -0.4162 | 1.0589 -0.7258 0.6442 0.3001 1.0349 -0.3846 |
| period 6 (b) | 1.1580 -0.8042 0.4419 0.4853 0.8028 0.2433 | 1.1457 -0.7699 0.4508 0.4387 0.7972 0.1960 | 1.1454 -0.7907 0.4295 0.7903 0.1828 0.4818 |

  As the paper says, no period-3 orbit exists; the period-4 orbit is not found by -p6.
- Stability (largest cycle multiplier magnitude): exact 1.92 / 3.01 / 28.1 / 27.5 (fixed,
  period 2, 6a, 6b); upo prints 1.71 / 2.42 / 19.8 / 14.8. upo's number is exp of the mean log
  growth of a perturbation through its own kernel-smoothed fitted model (upo.f, function stab),
  so smoothing (-v 0.1) and noise bias it low. The paper does not quote stabilities.

## Fig. 2: false nearest neighbours, Hénon and Hénon + 10 % noise — REPRODUCED

Read from the published figure: Hénon 0.67, 0, 0, 0, 0; noisy 0.97, 0.35, 0.07, 0.02, 0.

| Build | Hénon m = 1..5 | Hénon + 10 % noise m = 1..5 |
|---|---|---|
| current | 0.668 0 0 0 0 | 0.968 0.339 0.067 0.014 0.007 |
| 2007 | 0.668 0 0 0 0 | 0.968 0.339 0.067 0.014 0.007 |
| 2015 | 0.668 0 0 0 0 | 0.968 0.339 0.067 0.014 0.007 |
| 2.1 x86-64 | 0.669 0 0 0 0 | 0.967 0.341 0.067 0.014 0.007 |
| 2.1 i386 | 0.673 0 0 0 0 | 0.960 0.343 0.106 0.045 0.016 |

The table uses Gaussian noise (`makenoise -g`), as the paper's text says. With makenoise's
default (uniform noise, which the authors' own upo script uses) the noisy curve is
0.968 0.339 0.067 0.014 0.007 in the 64-bit builds; at this length the two cannot be told apart.

Gaussian noise, all builds: current / 2007 / 2015 0.952 0.330 0.101 0.025 0.012;
2.1 x86-64 0.952 0.330 0.099 0.024 0.012; 2.1 i386 0.966 0.323 0.097 0.036 0.015.

Settings not given in the paper: 1000 points, escape factor 10, delay 1, Theiler window 0.
Escape factor 10 was the default until 3.0 (2.1 `-f` default 10.0; 3.0 default 2.0): with the
3.0 default the figure does not come out (clean Hénon 0.851, 0.317, 0.308, 0.273, 0.265: it never drops to zero). Sensitivity scan
(current build):

| Length | f | Hénon m = 1..3 | noisy m = 1..5 |
|---|---|---|---|
| 1000 | 3 | 0.78 0.09 0.07 | 0.99 0.70 0.44 0.28 0.19 |
| 1000 | 5 | 0.72 0 0 | 0.98 0.55 0.24 0.11 0.05 |
| 1000 | 10 | 0.67 0 0 | 0.97 0.34 0.07 0.01 0.01 |
| 1000 | 15 | 0.64 0 0 | 0.94 0.23 0.04 0.01 0.00 |
| 1000 | 20 | 0.61 0 0 | 0.92 0.16 0.04 0.00 0.00 |
| 2000 | 10 | 0.73 0 0 | 0.98 0.45 0.12 0.03 0.01 |
| 5000 | 10 | 0.78 0 0 | 0.99 0.60 0.21 0.06 0.02 |
| 10000 | 10 | 0.80 0 0 | 1.00 0.69 0.27 0.08 0.03 |

### Lorenz curve — REPRODUCED (shape; exact m = 2 value depends on unstated settings)

Published: 1.0, 0.08, 0, 0, 0. TISEAN's lorenz (3.0.1 on; 2.1 gets the same file), 10 samples
per time unit, 5000 points, delay 1, escape factor 10 (fig2_lorenz.sh): **0.982 0.063 0 0 0 in
every build** (2.1 i386 and x86-64, 2007, 2015, current). The 2007 lorenz writes a file with a
different hash from 2015's but the same curve. Scan (current, escape factor 10): m = 2 value
0.04-0.13 for 10-20 samples per time unit and delay 1-2, always 0 from m = 3.

### Bug found: false_nearest ignored the delay until the authors' 2009 patch

Same Lorenz file (100 samples per time unit, 5000 points), escape factor 10:

| Build | -d 1 | -d 10 |
|---|---|---|
| 2.1 x86-64 | 0.887 0.001 0 0 0 | 0.887 0.000 0 0 0 |
| 2.1 i386 | 0.888 0 0 0 0 | 0.888 0 0 0 0 |
| 2007 (3.0.1) | 0.888 0.001 0 0 0 | 0.889 0.001 0 0 0 |
| current | 0.885 0 0 0 0 | 0.979 0.056 0 0 0 |

2.1 and 3.0.1 silently use delay 1 whatever -d says (the 2009 patch's third fix). Results
published with a delay above 1 from these versions were computed at delay 1. Fig. 2 is not
affected if it used delay 1, as the reproduction does.

## Correlation dimension of the Hénon map (d2) — REPRODUCED

Accepted value about 1.21 (Grassberger and Procaccia 1983). d2_henon.sh (commands of the Sydney
group's worked example: 10000 points, d2 -d1 -M1,4 -t20, av-d2 -a2, mean slope m = 2-4 over
0.003-0.03): **D2 = 1.199** in 2.1 x86-64, 2007, 2015, current; 1.186 in 2.1 i386. Correlation
sums identical in 2.1 x86-64, 2007 and 2015; current differs in the last digits (later d2 fixes).

## Fig. 14: ghkss on pure Gaussian noise — REPRODUCED (qualitatively)

From the text: m = 7, q = 2, 10 iterations, at least 50 neighbours (-k50; default 30 in 2.1,
50 in 3.0). Not given: length (5000 used), variance (1 used). fig14_ghkss.sh, plot_fig14.py.
Every build turns the noise (rms 0.99) into a spurious cross-shaped structure along the axes
within about ±1 (rms 0.38), as in the published figure; the exact shape depends on the noise
sample. 2007, 2015 and current agree bit for bit; 2.1 x86-64 differs in the last digits;
2.1 i386 draws different noise and gives a different cross.

## Fig. 12: simple nonlinear noise reduction of the breath data (lazy) — REPRODUCED

Data located with the book (Kantz & Schreiber 2nd ed., Appendix B.5, Marty's copy): Santa Fe
set B, air flow through the nose, "two samples of 2048, respectively, 4096 successive
measurements ... The shorter segment starts with the 12750th measurement of the original
series, the longer one with the 305th." PhysioNet b1.txt + b2.txt concatenated, column 2,
values 12750-14797, divided by 10000 (scaling not stated; it puts the data on the paper's axes).
Program lazy (named in the paper), -m7 -r0.4 -i3: lazy sets each later radius to the rms
correction, which is the caption's "starting with neighborhoods of size 0.4".

- The raw delay plot matches the published upper panel point for point in structure, so the
  segment and scaling are right; the cleaned loop matches the lower panel
  (figures/fig12_breath_lazy.png).
- Radii after each iteration, all 64-bit builds (2.1, 2007, 2015, current): 0.0903334394,
  0.0177935902, 0.00255318242 (identical; g77 and gfortran only print them differently).
  i386: 0.0903349221, 0.0178105645, 0.00257249526.
- First attempt with nrlazy (the C program) and a fixed radius 0.4 did not give the figure:
  nrlazy keeps the radius fixed. The program matters, and the paper names it.

## Data for the experimental figures

- Breath rate (Figs. 12, 17, 19): Santa Fe competition data set B (paper's own text), on
  PhysioNet (physionet.org/content/santa-fe/1.0.0, Open Data Commons Attribution 1.0);
  b1.txt sha256 dc27dee4..., b2.txt sha256 92140a81.... Open: which column (paper: "air flow
  through the nose"; PhysioNet column 2: chest volume), which segment, which scaling (the
  channel clips at ±32760). Book Appendix B should say.
- NMR laser (Figs. 13, 18): book B.2 says the data came from L. Flepp and J. Simonet (ETH
  Zurich), 38000 stroboscopic values after SVD; not public. Ask the authors / Zurich group.
- Book Appendix B, public data: B.1 NH3 laser = Santa Fe set A (10000 values); B.6 atrial
  fibrillation = MIT-BIH record 08219 (PhysioNet). Not public as far as known: B.2 NMR laser,
  B.3 vibrating string (Otago), B.4 Taylor-Couette, B.7 ECG (Saratov), B.8 phonation, B.9
  postural control, B.10 CO2 laser, B.11 electric circuit, B.12 Nd:YAG laser, B.13 wind (Risø).
- CO laser (Figs. 6, 9, 10, 16), magneto-cardiogram (1, 3, 15), vibrating string (5): not searched yet.

## x87 (i386 build)

The i386 programs are 32-bit ELF executables with x87 instructions and no SSE (upo: 1233 x87
arithmetic instructions, 0 xmm). They run natively: x86-64 processors still execute x87 in
hardware, so these runs use real 80-bit x87 arithmetic, as the authors' machines did in 2000.
Basic x87 operations (add, multiply, divide, square root) are exactly specified, so they give
the same bits on any x87; the transcendental instructions (upo uses f2xm1, fyl2x, fyl2xp1,
fscale for exp/log) are only specified to about 1 ulp and can differ between processor
generations. A software emulator (QEMU) would not be more faithful: it approximates x87 with
its own software routines. Faithful-to-the-bit for the transcendentals would need period
hardware. Run here on an Intel i7-12650H.

## Pinning "current" (2026-12-29)

docker/tisean-sydney: maintained version at Sydney commit da452ca, gcc/gfortran 14 (Debian trixie,
base image digest and snapshot.debian.org archive pinned), all 80 programs static (readelf
check). run.sh "current" = tisean:sydney-da452ca. Against the earlier local build (fork main of
2026-12-17, host gcc): every reproduction byte-identical (Figs 2, 8, 12, 14, 17, D2) except
surrogates (Fig 19): a different shuffle, same rms 0.1003.

## Figs 4, 7, 11: not rerunnable

All three use the CO2 laser of ref. [35] (maxima 2600-2850, ~50 samples between maxima).
docs/tutorial/amplitude.dat is a different series (range -14.6..17.3, mean 0.15, median 33
samples between maxima).

## Fig 20: annealed surrogates (fig20_annealing.sh, fig20_data.py, plot_fig20.py)

Input: x_n = 0.7 x_{n-1} + eta_n, s = x^3, 2000 samples, artefact = 80 at samples 200-220
(level read from the figure; not given). Same file for all builds (stdlib Python, seed 1999).
Statistic: predict -m3 -d1 -v0.25 -s1 (not given in the paper). Data error 10.3039894 in all
builds. Annealing (-D25 -X exclude.dat -C1e-5) reaches cost ~7e-6 in seconds.

| build | Fourier, 19 | annealed, 19 | Fourier, 99 | annealed, 99 |
|---|---|---|---|---|
| current, 2007, 2015, 2.1 | 0/19 below data | 2/19 | 0/99 (p 0.01) | 9/99 (p 0.10) |
| 2.1 i386 | 0/19 | 0/19 | 0/99 (p 0.01) | 4/99 (p 0.05) |

(99-surrogate runs: current, 2007, i386.) Fourier surrogate errors 12.3-13.0 vs data 10.30:
the spurious rejection reproduces decisively. Annealed errors 10.07-11.8: most of the effect
goes, but the data sit in the low tail (p 0.05-0.10), so "a correct test" is partly
reproduced. The annealed surrogates differ between builds (same seeds).

Finding: surrogates seeds SLATEC RAND with sqrt(-I); RAND uses only the seed's fractional part
(R mod 1), so seeds 1, 4, 9, 16 ... all give the same surrogate (checked: identical files).

## upo_henon: authors' 2.1 binary vs our i386 build (2026-12-29)

Only difference in the CI comparison: upo -m2 -v0.05 -p1 -n300 on tests/data/henon.dat. Same
orbit (0.6337943); stability 1.84747672 (authors' binary, all 64-bit builds) vs 0.673901141 (our
i386, g77 2.95 -O). Rebuilt i386 with -ffloat-store: 0.673904836 (position now matches 64-bit
exactly). With -O0: 1.8474766 (matches). On Fig. 8's i386 input the fixed point's stability is
1.710 (-O) vs 1.346 (-O0), period 6 17.27/9.30 vs 18.13/9.01. stab() averages log growth over
1000 renormalized single-precision steps through the kernel model: ill-conditioned, so any
rounding difference (register allocation under -O) moves it. Recipe left at -O (configure
default); documented in the article. Positions unaffected.
