#!/usr/bin/env bash
set -u
HERE=$(dirname "$(readlink -f "$0")")
F="$HERE/frost-date-lookup"
fails=0

# 1. Boston zip → zone 6b → April 5 last spring frost.
out=$("$F" 02139)
if echo "$out" | grep -q "April 5"; then
  echo "ok: 02139 (Boston) → April 5 last spring frost"
else
  echo "FAIL: 02139 should hit zone 6b" >&2
  echo "$out" >&2
  fails=$((fails + 1))
fi

# 2. Miami zip → zone 10a.
out=$("$F" 33101)
if echo "$out" | grep -q "10a"; then
  echo "ok: 33101 (Miami) → zone 10a"
else
  echo "FAIL: 33101 should hit 10a" >&2
  fails=$((fails + 1))
fi

# 3. Direct zone lookup.
out=$("$F" --zone 5a)
if echo "$out" | grep -q "April 20"; then
  echo "ok: --zone 5a → April 20 last spring"
else
  echo "FAIL: zone 5a wrong" >&2
  fails=$((fails + 1))
fi

# 4. City lookup.
out=$("$F" --city "Seattle, WA")
if echo "$out" | grep -q "8b"; then
  echo "ok: Seattle, WA → zone 8b"
else
  echo "FAIL: Seattle should hit 8b" >&2
  fails=$((fails + 1))
fi

# 5. Unknown zip errors.
if "$F" 99999 >/dev/null 2>&1; then
  echo "FAIL: unknown zip should error" >&2
  fails=$((fails + 1))
else
  echo "ok: unknown zip errors"
fi

# 6. --list shows zones.
if "$F" --list | grep -qi "zone"; then
  echo "ok: --list works"
else
  echo "FAIL: --list missing header" >&2
  fails=$((fails + 1))
fi

if [ "$fails" -gt 0 ]; then
  echo
  echo "$fails test(s) failed" >&2
  exit 1
fi

echo
echo "all good"
