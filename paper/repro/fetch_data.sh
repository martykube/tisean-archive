#!/bin/sh
# Download the experimental data used by the reproductions and check them.
# Santa Fe competition data set B (PhysioNet santa-fe 1.0.0, Open Data Commons Attribution 1.0).
#   fetch_data.sh DIR
set -e
mkdir -p "$1" && cd "$1"
for f in b1.txt b2.txt; do
  [ -f "$f" ] || curl -sSfL -o "$f" "https://physionet.org/files/santa-fe/1.0.0/$f"
done
sha256sum -c - <<'SUMS'
dc27dee4e09335d9d890391e2401b160ffa59aae8f3b40e8e844e1ea242817c5  b1.txt
92140a81e035b6ad1dfc17adfba6d4479516d359cc3dc36804b828e9b02d38a6  b2.txt
SUMS
