#!/bin/sh
# Build the five TISEAN images used by the paper, under the tags the scripts expect.
# Needs Docker on x86-64 (the i386 image runs natively there) and network access for the build.
# TISEAN 2.1 is downloaded from the authors' website and checked against its SHA-256 sum; it is
# not part of this repository (it is not under an open licence).
#   build_images.sh            (from anywhere in the repository)
set -e
top=$(cd "$(dirname "$0")/../.." && pwd)
cd "$top"
docker build -t tisean:2.1 docker/tisean-2.1
docker build -t tisean:2.1-i386 docker/tisean-2.1-i386
docker build -t tisean:2007 docker/tisean-2007
git archive --format=tar.gz -o docker/tisean-2015/authors-2015.tar.gz authors-2015
docker build -t tisean:authors-2015 docker/tisean-2015
docker build -t tisean:sydney-da452ca docker/tisean-sydney
docker images --format '{{.Repository}}:{{.Tag}} {{.ID}}' | grep '^tisean:' | sort
