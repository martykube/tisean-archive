# ReScience C submission issue

Submitted 2026-12-29 as https://github.com/ReScience/submissions/issues/172 (Reproduction
template). The text below is what was submitted.

Title: **[Rp] Practical implementation of nonlinear time series methods: The TISEAN package**

---

**Original article:** R. Hegger, H. Kantz and T. Schreiber, "Practical implementation of nonlinear time series methods: The TISEAN package", Chaos 9, 413-435 (1999), https://doi.org/10.1063/1.166424

**PDF URL:** https://github.com/martykube/tisean-archive/blob/49737b8faedd/paper/article/article.pdf (as submitted; latest version: https://github.com/martykube/tisean-archive/blob/main/paper/article/article.pdf)
**Metadata URL:** https://github.com/martykube/tisean-archive/blob/49737b8faedd/paper/article/metadata.yaml
**Code URL:** https://github.com/martykube/tisean-archive (reproduction scripts in `paper/repro`, builds in `docker/`)

**Scientific domain:** Nonlinear dynamics, time series analysis
**Programming language:** Fortran 77, C (the original programs); POSIX shell and Python (scripts)
**Suggested editor:** Konrad Hinsen, or Georgios Detorakis

This is a reproduction: the paper's examples rerun with the authors' own programs, built from their original sources (versions 2.1 of 2000 to the maintained version of 2026) with compilers of the time, in containers. Six figures are reproduced, one in part and two panels of another, thirteen use recordings that were never published, and the report documents a changed default, a bug fixed in 2009, and a data segment located only through the companion book. The reproductions run network-off; `paper/repro/README.md` says how to rerun each figure.

Notes for the editor:

- This project came out of an attempt to recreate calculations from my 1993 PhD dissertation at the University of Virginia. The work reproduced here is not mine: I am not a collaborator of the original authors. I have contributed small fixes to the maintained version of TISEAN (University of Sydney, https://github.com/DynamicsAndNeuralSystems/tisean); that version is one of the five builds compared.
- TISEAN 2.1 is not under an open licence, so it is not redistributed: the recipe downloads it from the authors' website and checks its checksum. Versions 3.0 and later are GPL.
- I have been in contact with the original authors about the licence of the early versions, and informed them of this reproduction and its results on 29 December 2026.
- The article was prepared with the help of an AI assistant (Claude, Anthropic), as stated in the acknowledgements; I checked the results and am responsible for them.

---

## Checklist before opening the issue (not part of the issue)

- [x] Contact the authors about the paper itself, and ask about the CO2 and NMR laser data (sent 2026-12-29).
- [x] `paper/repro/README.md` with one command per figure and the expected numbers.
- [x] CI job that rebuilds the images and reruns the reproductions (job "paper"; passes locally, first CI run after push).
- [x] Fig. 20 (annealed surrogates): partly reproduced.
- [x] Fig. 21 panels (a), (b).
- [x] Explain the `upo_henon` difference: upo's stability is ill-conditioned; g77 2.95 -O vs -O0 alone changes it.
- [ ] (after acceptance) Zenodo DOI for a tagged release of tisean-archive, in metadata.yaml (code doi).
- [x] Marty reads the whole article (2026-12-29: "it rocks").
