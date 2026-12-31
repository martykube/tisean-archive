# Rerunning the reproductions

Scripts for the article in `../article` ([Rp] Hegger, Kantz and Schreiber, *Practical
implementation of nonlinear time series methods: The TISEAN package*, Chaos 9, 413, 1999).
Each script runs TISEAN programs from five builds, in Docker containers with the network off,
and prints one summary line per build. The numbers below are what you should get.

## Requirements

- Linux on x86-64 with Docker (the 32-bit build runs natively on x86-64; no emulator).
- Network access once, to build the images and fetch the breath data.
- Python 3 with numpy and matplotlib for `henon_orbits.py` and the plots (the data generator
  `fig20_data.py` needs only the standard library).
- About 5 minutes for everything on 16 cores, after the images are built (about 15 minutes).

## Steps

```sh
paper/repro/build_images.sh                # five images: tisean:2.1, tisean:2.1-i386,
                                           # tisean:2007, tisean:authors-2015, tisean:sydney-da452ca
paper/repro/run_all.sh /tmp/tisean-repro   # every figure, every build, plus the plots
```

`build_images.sh` downloads TISEAN 2.1 from the authors' website and checks its SHA-256 sum;
2.1 is not under an open licence, so it is not in this repository. `run_all.sh` downloads the
Santa Fe data set B files from PhysioNet (`fetch_data.sh`, checksums included) unless you
pass a folder that has them.

Each script also runs alone: `SCRIPT OUTDIR BUILD...` (the breath-data scripts take the data
folder first). `run.sh BUILD PROGRAM ARGS` runs one program; BUILD `current` means
`tisean:sydney-da452ca`, the maintained version pinned to a commit.

## The builds

| Tag | Source | Compilers |
|---|---|---|
| `tisean:2.1-i386` | TISEAN 2.1 (2000) | gcc/g77 2.95, Debian 2.2, 32-bit, x87 |
| `tisean:2.1` | TISEAN 2.1 (2000) | gcc 4.1, g77 3.4, Debian 4.0 |
| `tisean:2007` | TISEAN 3.0.1 (2007) | gcc 4.1, g77 3.4, Debian 4.0 |
| `tisean:authors-2015` | tag `authors-2015` of this repository | gcc/gfortran 4.9, Debian 8 |
| `tisean:sydney-da452ca` ("current") | github.com/DynamicsAndNeuralSystems/tisean at da452ca | gcc/gfortran 14, Debian 13 |

Recipes are in `docker/`; base images and package archives are pinned.

## Expected results

"64-bit" means current, 2007, 2015 and 2.1 x86-64. Input hashes differ between builds where
the programs print numbers in a different format (`0.09` against `9.0E-02`); the values agree.

| Script | Paper | Expected |
|---|---|---|
| `fig2_fnn.sh` | Fig. 2, Hénon, false nearest neighbours, m = 1..5 | escape factor 10: clean 0.668 0 0 0 0 (2.1 x86-64 0.669, i386 0.673); Gaussian noise 0.952 0.330 0.101 0.025 0.012 (2.1: 0.952 0.330 0.099 0.024 0.012; i386 0.966 0.323 0.097 0.036 0.015). Escape factor 2 (the 3.0 default): clean 0.851 0.317 0.308 0.273 0.265, no drop to zero. Published: 0.67 0 0 0 0 and 0.97 0.35 0.07 0.02 0 |
| `fig2_lorenz.sh` | Fig. 2, Lorenz | 0.982 0.063 0 0 0, all builds (published 1.0 0.08 0 0 0) |
| `fig8_upo.sh` | Fig. 8, periodic orbits | 4 orbits in every build (fixed point, period 2, two period 6); 64-bit builds identical, input hash 7b30bfb3001f; stabilities 1.708, 2.418, 19.77, 14.76 |
| `henon_orbits.py` | exact orbits for Fig. 8 | fixed point 0.631354477 (stability 1.924), period 2 0.9758/-0.4758 (3.010), period 6 stabilities 27.51 and 28.13 |
| `d2_henon.sh` | correlation dimension, Hénon | D2 = 1.199 (64-bit), 1.186 (i386); accepted value about 1.21 |
| `fig12_lazy.sh` | Fig. 12, lazy on breath data | radii 0.0903334394 0.0177935902 0.00255318242 (64-bit), 0.0903349221 0.0178105645 0.00257249526 (i386) |
| `fig14_ghkss.sh` | Fig. 14, ghkss on noise | ten iterations written; noise rms 0.988, after 10 iterations 0.380 (the plot shows the cross) |
| `fig17_lyapk.sh` | Fig. 17, lyap_k on breath data | identical output in all five builds, hash 29c7b56071d0, 264 lines |
| `fig19_surrogates.sh` | Fig. 19 | noise rms 0.1003 in all builds; the surrogate itself differs between compiler generations |
| `fig21_surrogates.sh` | Fig. 21 (a), (b) | Hénon one-step residual rms: data 0.0000, surrogate 0.9749 (i386 0.9636). Panels (c)-(f) need a user-written cost function |
| `fig20_annealing.sh` | Fig. 20 | data error 10.3039894; surrogates at least as predictable as the data: Fourier 0/99; annealed 9/99 (64-bit), 4/99 (i386). The slowest step (about 10 minutes on 16 cores); `NSURR=19` for a quick run: Fourier 0/19, annealed 2/19 (64-bit), 0/19 (i386) |

The plots (`fig12.png`, `fig14.png`, `fig17.png`, `fig19.png`, `fig20.png`, `fig21.png`) put the published
figure (from `docs/chaospaper`) next to the reproduction; the article's copies are in
`../figures`. `RESULTS.md` has the working notes, the sensitivity scans and the bugs found.

`check_expected.sh LOG` compares a `run_all.sh` log with `expected.txt` (64-bit lines exactly;
i386 differences are reported as warnings, since x87 transcendental instructions can differ
in the last bit between CPU models). CI runs both on every push (job "Paper reproductions").
