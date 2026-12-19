#!/bin/sh
# Benchmark the selected EvolveMul full-width multiplication kernels on Pi 5 or Apple M4.
set -eu

if [ "$(uname -s)" = Darwin ]; then
    exec python3 -B "$(dirname -- "$0")/bench_mul_m4.py" evm "$@"
fi
. "$(dirname -- "$0")/bench-mul-common.sh"

work=$(mktemp -d)
trap 'rm -rf -- "$work"' EXIT
trap 'exit 1' HUP INT TERM

select_archive() {
    archive_bits=$1
    set -- "$root/aarch64/mull/${archive_bits}bits/top/cortex-a76/"*.opt.*.s
    [ "$#" -eq 1 ] && [ -f "$1" ] ||
        fail "Expected one selected Cortex-A76 archive for $archive_bits bits."
    filename=${1##*/}
    hash_prefix=${filename%.s}
    hash_prefix=${hash_prefix##*.}
    actual_hash=$(sha256sum "$1" | cut -d ' ' -f 1)
    case "$hash_prefix" in
        ''|*[!0-9a-f]*) fail "Invalid SHA-256 prefix in $filename." ;;
    esac
    case "$actual_hash" in
        "$hash_prefix"*) ;;
        *) fail "SHA-256 mismatch for $filename." ;;
    esac
    printf '%s-bit archive %s SHA-256 %s\n' "$archive_bits" "$filename" "$actual_hash" >&2
    printf '%s\n' "$1"
}

printf '%s, CPU %s, governor %s\n' "$model" "$CPU" "$governor"
printf '%s\n' "$compiler_id"
printf '%8s %24s %10s\n' 'Bits' 'EvolveMul cycles/call' 'Checks'
for bits in $bench_widths; do
    artifact=$(select_archive "$bits")
    bench_size "$bits" -DBENCH_EVOLVEMUL "-DKERNEL=mul$bits" "$artifact"
done
