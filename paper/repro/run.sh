#!/bin/sh
# Run one TISEAN program from a given build, network off, in the current directory.
#   run.sh BUILD PROGRAM [ARGS...]
# BUILD is a Docker image tag (tisean:2.1, tisean:2007, ...) or "current", which uses the
# programs in $TISEAN_CURRENT (a build of the maintained version; default ~/tisean/current/bin).
# Standard input and output pass through.
set -e
build=$1; shift
prog=$1; shift
if [ "$build" = current ]; then
  exec "${TISEAN_CURRENT:-$HOME/tisean/current/bin}/$prog" "$@"
fi
exec docker run --rm -i --network none -u "$(id -u):$(id -g)" -v "$PWD":/work -w /work "$build" "/bin/$prog" "$@"
