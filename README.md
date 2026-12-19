# TISEAN, preserved

```
_______________________________________________________________________________

        _/_/_/_/_/  _/     _/_/_/     _/_/_/_/     _/_/     _/      _/ 
           _/      _/   _/      _/   _/         _/    _/   _/      _/  
          _/      _/   _/           _/         _/    _/   _/_/    _/   
         _/      _/     _/_/_/     _/_/_/_/   _/_/_/_/   _/  _/  _/    
        _/      _/           _/   _/         _/    _/   _/    _/_/     
       _/      _/   _/      _/   _/         _/    _/   _/      _/      
      _/      _/     _/_/_/     _/_/_/_/   _/    _/   _/      _/       
     
     Nonlinear time series pproject
     Copyright (C) Rainer Hegger & Thomas Schreiber (1998-2007) 
_______________________________________________________________________________
```

*The logo from the 3.0.1 release, as the authors wrote it (file `logo`).*

TISEAN is a package of about 80 programs for nonlinear time-series analysis, written by Rainer Hegger, Holger Kantz and Thomas Schreiber and published with R. Hegger, H. Kantz and T. Schreiber, *Practical implementation of nonlinear time series methods: The TISEAN package*, Chaos **9**, 413 (1999), [doi:10.1063/1.166424](https://doi.org/10.1063/1.166424).
It has been used in hundreds of published papers.

**Can you still reproduce a result computed with TISEAN years ago?**
This repository is here to make the answer yes: it keeps each version of TISEAN since the 2007 release, with a way to build and run it today, and checks that those builds still work.

For current work, consider the maintained TISEAN at [DynamicsAndNeuralSystems/tisean](https://github.com/DynamicsAndNeuralSystems/tisean).
This repository is an archive. It is not an official TISEAN release.

## The versions

| Version | Source in this repository | Runnable build |
|---|---|---|
| 0.9 (1999) to 2.1, and 3.0.0 (February 2007): earlier releases, still on the TISEAN website or the Internet Archive, some with the authors' own binaries | planned | planned |
| 3.0.1, March 2007: the authors' last release | tag `upstream-3.0.1` | compiled with the compilers of 2007 (gcc 4.1, g77 3.4), statically linked: [download](#run-the-2007-build) |
| 3.0.1 with the authors' `false_nearest` patch, March 2009 | planned | planned |
| The authors' fixes through July 2015 | tag `authors-2015` | planned |
| hctsa's copy of TISEAN, 2013 to 2026 | planned | planned |
| Later versions of the maintained repository | planned | planned |

Every build is compiled with the tools of its time, kept as a release with fingerprints of every file, and rebuilt and run by continuous integration, so that when a way of running old programs stops working, it shows here first.

## Run the 2007 build

Pre-built programs for x86-64 Linux: statically linked, so they need nothing installed.

```sh
curl -LO https://github.com/martykube/tisean-archive/releases/download/tisean-3.0.1-2007-3f93f9f240d2/tisean-3.0.1-2007-bin.tar.gz
tar xzf tisean-3.0.1-2007-bin.tar.gz && cd tisean-3.0.1-2007
bin/henon -l1000 -V0 -o henon.dat && bin/d2 -d1 -M1,4 -t10 -V0 henon.dat
```

The same release has the programs as a Docker image; [ARCHIVE.md](docker/tisean-2007/ARCHIVE.md) says how it was made, where every part came from, and how to check it.
These are the 2007 programs, bugs included, kept just as they were used.

## Which version did a paper use?

A paper usually gives a year, not a version. Between March 2007 and April 2015 the release was 3.0.1, with one published fix: a patch for `false_nearest` (March 2009, on the TISEAN website) that changes its output for single-column data. The authors' other fixes from those years arrived together in one commit in April 2015, followed by their later fixes through July 2015.

- Computed between 2007 and 2015: 3.0.1, with or without the 2009 `false_nearest` patch.
- Computed in 2015 or later: 3.0.1 or a later version; run both and compare.
- Computed with [hctsa](https://github.com/benfulcher/hctsa), which carried its own copy of TISEAN: that copy (an archive build is planned).
- [CHANGELOG.md](https://github.com/DynamicsAndNeuralSystems/tisean/blob/main/CHANGELOG.md) in the maintained repository lists every later change and whether it changes the output.

To get the source as of a date: `git checkout $(git rev-list -1 --before=2015-06-01 main)`.

## Same code as the original

The first commit of this repository holds the same files as the 3.0.1 release on the [TISEAN website](https://www.pks.mpg.de/tisean/TISEAN_3.0.1.tar.gz).
Two fingerprints tie them together:

| Fingerprint | SHA-256 | What it shows |
|---|---|---|
| The release tarball, `TISEAN_3.0.1.tar.gz` | `cd6662505a2e411218f5d34ccb8bf206a6148b6c79b1cc8e4fa4dc11dfd00534` | You have the authors' download, unchanged. |
| Its files: every file's SHA-256, sorted by name, then the SHA-256 of that list | `0c3b1c8df28dc6c8388c50698308b59a81082cb0ff66948380980b7859a80b70` | Tag `upstream-3.0.1` has the same files. |

The tarball and a copy made by git can never have the same fingerprint (dates, order and compression differ), so the second fingerprint compares the files themselves.
Get the files one of two ways, then fingerprint them:

```sh
mkdir orig && git archive upstream-3.0.1 | tar x -C orig        # from this repository
tar xzf TISEAN_3.0.1.tar.gz && mv Tisean_3.0.1 orig             # or from the website
cd orig && find . -type f | LC_ALL=C sort | xargs sha256sum | sha256sum
```

## Citing

Cite R. Hegger, H. Kantz and T. Schreiber, Chaos **9**, 413 (1999), [doi:10.1063/1.166424](https://doi.org/10.1063/1.166424), and, for the surrogate data programs, T. Schreiber and A. Schmitz, *Surrogate time series*, Physica D **142**, 346 (2000), [doi:10.1016/S0167-2789(00)00043-9](https://doi.org/10.1016/S0167-2789(00)00043-9).
To make a result reproducible, also name the build you used, for example "TISEAN 3.0.1, 2007 build, release `tisean-3.0.1-2007-3f93f9f240d2` of github.com/martykube/tisean-archive".

## License

TISEAN is licensed under the GNU General Public License, version 2 or later (see [COPYING](COPYING)).
The copyright to each program is held by the authors named in its source code.
Additions in this repository are under the same license.
