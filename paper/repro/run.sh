#!/bin/sh
# Run one TISEAN program from a given build, network off, in the current directory.
#   run.sh BUILD PROGRAM [ARGS...]
# BUILD is a Docker image tag (tisean:2.1, tisean:2007, ...) or "current": the maintained
# version pinned to a commit, image tisean:sydney-da452ca (docker/tisean-sydney). Set
# TISEAN_CURRENT to a directory of programs to use a local build instead.
# Standard input and output pass through.
set -e
build=$1; shift
prog=$1; shift
if [ "$build" = current ]; then
  if [ -n "$TISEAN_CURRENT" ]; then exec "$TISEAN_CURRENT/$prog" "$@"; fi
  build=tisean:sydney-da452ca
fi
exec docker run --rm -i --network none -u "$(id -u):$(id -g)" -v "$PWD":/work -w /work "$build" "/bin/$prog" "$@"
