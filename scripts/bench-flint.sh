#!/bin/sh
# Benchmark the installed FLINT full-width limb multiplication routine on Pi 5.
set -eu

. "$(dirname -- "$0")/bench-mul-common.sh"

version=$(pkg-config --modversion flint) || fail 'The installed FLINT development library is required.'
flags=$(pkg-config --cflags --libs flint) || fail 'Unable to read FLINT build flags.'

work=$(mktemp -d)
trap 'rm -rf -- "$work"' EXIT
trap 'exit 1' HUP INT TERM

printf '%s, CPU %s, governor %s\n' "$model" "$CPU" "$governor"
printf 'FLINT %s, %s\n' "$version" "$compiler_id"
printf '%8s %24s %10s\n' 'Bits' 'FLINT cycles/call' 'Checks'
for bits in $bench_widths; do
    # pkg-config supplies a word-separated list of compiler and linker flags.
    bench_size "$bits" -DBENCH_FLINT $flags
done
