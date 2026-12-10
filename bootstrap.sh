#!/usr/bin/env bash
set -u
cd "$(dirname "$0")" || exit 1
if ! command -v cc >/dev/null; then
  [ -z "${ID_IN_NIX:-}" ] && command -v nix >/dev/null && ID_IN_NIX=1 exec nix develop --command "$PWD/bootstrap.sh" "$@"
  echo "bootstrap.sh: no C compiler (cc) on PATH and nix develop is unavailable: install cc, or install nix and re-run" >&2
  exit 1
fi
std="${IDSTD_HOME:-}"
for d in idstd ../idstd; do [ -n "$std" ] || { [ -d "$d" ] && std="$d"; }; done
[ -d "$std" ] || { echo "bootstrap.sh: idstd not found: clone idstd beside $(basename "$PWD") (as ../idstd), or set IDSTD_HOME=/path/to/idstd, then re-run" >&2; exit 1; }
export IDSTD_HOME="$(cd "$std" && pwd)"
fail() { echo "bootstrap.sh: step '$1' failed: $2" >&2; exit 1; }
build() {
  [ -x "$3" ] && [ -z "$(find "$2" -name '*.id' -newer "$3" -print -quit)" ] && return 0
  echo "bootstrap.sh: $1" >&2
  idc/bin/idc "$2" -o "$3" || fail "$1" "fix the error above (or just re-run: a timeout resumes from caches); the compiler needs cc and idstd at $IDSTD_HOME"
}
build "compiler and demos/hello (2 min cold; re-run if it times out)" demos/hello demos/hello/hello.bin
for t in filerule agentscheck speccheck changed gate; do
  [ -d "$t" ] || fail "$t" "directory $t/ is missing: update the checkout (git pull, git submodule update --init)"
  build "$t" "$t" "$t/$t.bin"
done
printf '#!/bin/sh\nexec "$(dirname "$0")/idc/bin/idc" "$@"\n' > id.tmp && chmod +x id.tmp && mv -f id.tmp id || fail "./id" "check that the repo root is writable"
out="$(demos/hello/hello.bin bootstrap 2>&1)" && [ -n "$out" ] || fail "smoke test" "demos/hello/hello.bin did not run: delete it and re-run; if it persists, run ./id demos/hello"
echo "bootstrap.sh: done: use ./id --search TEXT, ./id --where NAME, ./id --explain CODE"
