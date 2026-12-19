#!/bin/sh
# Copy the programs out of a historical image into a plain tarball that needs
# no Docker: <name>/{bin/, COPYING, source/..., ARCHIVE.md}. Reproducible: same
# image, same bytes (file dates set to the version's date).
#   docker/make-tarball.sh <image> <name> <date> [output directory]
#   docker/make-tarball.sh tisean:3.0.1-2009 tisean-3.0.1-2009 2009-03-08
# (The 2007 build has its own script, docker/tisean-2007/make-tarball.sh.)
set -eu
image=$1 name=$2 date=$3 out=${4:-.}
here=$(cd "$(dirname "$0")" && pwd)
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
d=$tmp/$name
mkdir -p "$d"
c=$(docker create "$image" x)
docker cp "$c":/bin "$d/bin"
docker cp "$c":/share/tisean/COPYING "$d/COPYING"
docker cp "$c":/share/tisean/source "$d/source"
docker rm "$c" >/dev/null
cp "$here/tisean-2007/ARCHIVE.md" "$d/ARCHIVE.md"
chmod -R u+rwX,go+rX,go-w "$d"
tar -C "$tmp" --sort=name --mtime="${date}T00:00:00Z" --owner=0 --group=0 \
    --numeric-owner -cf - "$name" | gzip -n -9 > "$out/$name-bin.tar.gz"
echo "$out/$name-bin.tar.gz: $(ls "$d/bin" | wc -l) programs"
