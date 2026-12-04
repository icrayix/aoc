#!/usr/bin/env bash
# Usage: ./bench.sh 2026/day04.roc [extra hyperfine args...]
# The program must read its input from args (`input = args.last() ?? ""`) rather than
# importing the .txt; otherwise Roc may compute the answer at compile time.
set -euo pipefail

src=$1
shift
input=${src%.roc}.txt
name=$(basename "${src%.roc}")

if grep -q "'" "$input"; then
	echo "error: $input contains a single quote, which breaks the argv quoting" >&2
	exit 1
fi

out=$(mktemp -d)
trap 'rm -rf "$out"' EXIT

roc build "$src" --output="$out/$name" >/dev/null
# -N runs without a shell, so the input is expanded here and passed as one argv entry;
# -n keeps hyperfine from printing the whole input as the command name.
hyperfine -N --warmup 5 -n "$name" "$@" "$out/$name '$(cat "$input")'"
