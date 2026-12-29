#!/bin/sh
# Compare the summary lines of a run_all.sh log with expected.txt.
#   check_expected.sh LOG
# 64-bit builds must match exactly. A different line for tisean:2.1-i386 is reported but does
# not fail: x87 transcendental instructions (f2xm1, fyl2x) can differ in the last bit between
# CPU models, and the Hénon data amplify that.
set -e
here=$(cd "$(dirname "$0")" && pwd)
got=$(mktemp); exp=$(mktemp)
grep -E '^(current|tisean:[^ ]+): ' "$1" > "$got" || true
grep -E '^(current|tisean:[^ ]+): ' "$here/expected.txt" > "$exp"
fail=0
while IFS= read -r line; do
  if ! grep -qxF -- "$line" "$got"; then
    case $line in
      tisean:2.1-i386:*) echo "warning (i386): expected: $line" ;;
      *) echo "FAIL expected: $line"; fail=1 ;;
    esac
  fi
done < "$exp"
n=$(wc -l < "$exp")
rm -f "$got" "$exp"
[ $fail -eq 0 ] && echo "all $n expected lines found (i386 differences, if any, listed above)"
exit $fail
