# Shared setup and archived-kernel checks for the Pi 5 benchmarks.
fail() { printf '%s\n' "$*" >&2; exit 1; }

root=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
case "$(uname -s):$(uname -m)" in
    Linux:aarch64) ;;
    *) fail 'Run this benchmark on Raspberry Pi 5 with 64-bit Linux.' ;;
esac
model=$(tr -d '\000' </proc/device-tree/model)
case "$model" in
    'Raspberry Pi 5'*) ;;
    *) fail 'This benchmark targets Raspberry Pi 5.' ;;
esac

CPU=${CPU:-1}
REPS=${REPS:-51}
CALLS=${CALLS:-1000000}
export CPU REPS CALLS
for value in "$CPU" "$REPS" "$CALLS"; do
    case "$value" in ''|*[!0-9]*) fail 'CPU, REPS and CALLS must be integers.' ;; esac
done
[ "$REPS" -ge 3 ] && [ "$REPS" -le 101 ] && [ "$CALLS" -ge 1000 ] ||
    fail 'Set REPS to 3–101 and CALLS to at least 1000.'
taskset -c "$CPU" true || fail "CPU $CPU is unavailable."

compiler=$(command -v "${CC:-cc}") || fail 'A native AArch64 C compiler is required.'
compiler_version=$("$compiler" --version)
compiler_id=$(printf '%s\n' "$compiler_version" | sed -n '1p')
governor_path="/sys/devices/system/cpu/cpu$CPU/cpufreq/scaling_governor"
governor=$(cat "$governor_path" 2>/dev/null || printf 'unknown')

select_archive() {
    archive_bits=$1
    set -- "$root/mull/${archive_bits}bits/top/cortex-a76/"*.opt.*.s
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

bench_size() {
    bench_bits=$1
    shift
    artifact=$(select_archive "$bench_bits")
    "$compiler" -O3 -std=c11 -Wall -Wextra -Werror -mcpu=cortex-a76 \
        "-DBITS=$bench_bits" "-DKERNEL=mul$bench_bits" "-DREFERENCE=mul${bench_bits}_c" \
        "$root/scripts/bench-mul.c" "$root/mull/${bench_bits}bits/top/common/baseline.c" \
        "$artifact" "$@" -o "$work/bench"
    "$work/bench"
}
