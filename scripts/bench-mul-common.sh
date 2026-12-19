# Shared setup for the Pi 5 benchmarks.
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

bench_widths='256 512 768 1024 2048 4096 6144 8192 12288 16384 24576 32768 65536 131072'
if [ "$#" -gt 0 ]; then
    for bits do
        case "$bits" in
            ''|*[!0-9]*) fail "Unsupported multiplication width: $bits" ;;
        esac
        case " $bench_widths " in
            *" $bits "*) ;;
            *) fail "Unsupported multiplication width: $bits" ;;
        esac
    done
    bench_widths="$*"
fi

CPU=${CPU:-1}
for value in "$CPU" "${REPS:-51}" "${CALLS:-1000000}"; do
    case "$value" in ''|*[!0-9]*) fail 'CPU, REPS and CALLS must be integers.' ;; esac
done
[ "${REPS:-51}" -ge 3 ] && [ "${REPS:-51}" -le 101 ] || fail 'Set REPS to 3–101.'
if [ "${PAIRS+x}" = x ]; then
    case "$PAIRS" in ''|*[!0-9]*) fail 'PAIRS must be a positive integer.' ;; esac
    [ "$PAIRS" -gt 0 ] || fail 'PAIRS must be a positive integer.'
fi
taskset -c "$CPU" true || fail "CPU $CPU is unavailable."

compiler=$(command -v "${CC:-cc}") || fail 'A native AArch64 C compiler is required.'
compiler_version=$("$compiler" --version)
compiler_id=$(printf '%s\n' "$compiler_version" | sed -n '1p')
governor_path="/sys/devices/system/cpu/cpu$CPU/cpufreq/scaling_governor"
governor=$(cat "$governor_path" 2>/dev/null || printf 'unknown')

bench_size() (
    bench_bits=$1
    shift
    min_calls=1000
    case "$bench_bits" in
        131072) min_calls=256 ;;
    esac
    case "$bench_bits" in
        4096|6144|8192|12288|16384|24576|32768|65536|131072)
            reference=schoolbook
            reps=${REPS:-31}
            calls=${CALLS:-$((67108864 / bench_bits))}
            ;;
        *)
            reference=mul${bench_bits}_c
            reps=${REPS:-51}
            calls=${CALLS:-1000000}
            ;;
    esac
    [ "$calls" -ge "$min_calls" ] || fail "Set CALLS to at least $min_calls for $bench_bits bits."
    printf '%s bits: %s samples of %s calls; pinned user-mode hardware cycles\n' \
        "$bench_bits" "$reps" "$calls" >&2
    "$compiler" -O3 -std=c11 -Wall -Wextra -Werror -mcpu=cortex-a76 \
        "-DBITS=$bench_bits" "-DFUNCTION=mul$bench_bits" "-DREFERENCE=$reference" \
        "$root/scripts/bench-mul.c" "$root/aarch64/mull/${bench_bits}bits/top/common/baseline.c" \
        "$@" -o "$work/bench"
    CPU="$CPU" REPS="$reps" CALLS="$calls" "$work/bench"
)
