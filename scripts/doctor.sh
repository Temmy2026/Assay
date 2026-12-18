#!/usr/bin/env bash
# `make doctor`: report the Go version the module expects and check the local
# toolchain against it. The expected version is read from go.mod, the only
# place the patch version is written.
set -euo pipefail

ROOT=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
expected=$("$ROOT/scripts/go-version.sh" version)

echo "doctor: go.mod expects Go $expected"
if ! command -v go >/dev/null 2>&1; then
    echo "doctor: FAIL: the go toolchain is not on PATH" >&2
    echo "doctor: fix: install Go $expected or newer" >&2
    exit 1
fi

installed=$(go env GOVERSION 2>/dev/null || true)
installed=${installed#go}
echo "doctor: installed Go ${installed:-<unknown>}"

if [ -z "$installed" ]; then
    echo "doctor: FAIL: could not determine the installed Go version" >&2
    exit 1
fi

lowest=$(printf '%s\n%s\n' "$expected" "$installed" | sort -V | head -n 1)
if [ "$lowest" != "$expected" ]; then
    echo "doctor: FAIL: installed Go $installed is older than go.mod's $expected" >&2
    echo "doctor: fix: install Go $expected or newer" >&2
    exit 1
fi

echo "doctor: PASS: Go $installed satisfies go.mod's $expected"
