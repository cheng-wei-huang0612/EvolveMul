#!/bin/sh
# Tune GMP on Pi 5 or measure an installed GMP build on Apple M4.
# On M4, GMP_PCORE_PREFIX and GMP_ECORE_PREFIX select per-core builds.
set -eu

if [ "$(uname -s)" = Darwin ]; then
    exec python3 -B "$(dirname -- "$0")/bench_mul_m4.py" gmp "$@"
fi
. "$(dirname -- "$0")/bench-mul-common.sh"
gmp_version=6.3.0
archive="gmp-$gmp_version.tar.xz"
source_sha=a3c2b80201b89e68616f4ad30bc66aee4927c3ce50e33929ca819d5c43538898
gmp_flags='-O3 -std=gnu11 -mcpu=cortex-a76'
tune_precision=100000
cache=${BENCH_GMP_CACHE:-"${XDG_CACHE_HOME:-$HOME/.cache}/EvolveMul/bench-gmp"}
mkdir -p -- "$cache"
cache=$(CDPATH= cd -- "$cache" && pwd)

exec 9>"$cache/.lock"
flock 9
work=$(mktemp -d "$cache/.work.XXXXXXXX")
trap 'rm -rf -- "$work"' EXIT
trap 'exit 1' HUP INT TERM

max_frequency_path="/sys/devices/system/cpu/cpu$CPU/cpufreq/scaling_max_freq"
max_frequency=$(cat "$max_frequency_path" 2>/dev/null || printf 'unknown')
tuning_identity=$(printf '%s\n' 'Pi 5 GMP equal-width multiplication tuning, static build, cache format 2' \
    "$model" "$CPU" "$governor" "$max_frequency" "$compiler" "$compiler_version" \
    "$source_sha" "$gmp_flags" "$tune_precision")
printf '%s\n' "$tuning_identity" >"$work/tuning-identity"
key=$(sha256sum "$work/tuning-identity" | cut -d ' ' -f 1)
tuned="$cache/$key"

valid_cache() {
    [ -s "$tuned/tuning-identity" ] &&
        cmp -s "$work/tuning-identity" "$tuned/tuning-identity" &&
        [ -s "$tuned/gmp.h" ] && [ -s "$tuned/libgmp.a" ] &&
        [ -s "$tuned/gmp-mparam.h" ] &&
        (cd "$tuned" && sha256sum --check --status SHA256SUMS)
}

build_step() {
    label=$1
    shift
    printf '%s\n' "$label" >&2
    if ! "$@" >"$work/build.log" 2>&1; then
        tail -n 40 "$work/build.log" >&2
        fail "$label failed."
    fi
}

configure_gmp() (
    cd "$1"
    CC="$compiler" CFLAGS="$gmp_flags" "$source/configure" --disable-shared --enable-static
)

archive_matches() {
    printf '%s  %s\n' "$source_sha" "$1" | sha256sum --check --status
}

if ! valid_cache; then
    cat >"$work/probe.c" <<'EOF'
#include <gmp.h>
#include <stdio.h>
_Static_assert(GMP_NUMB_BITS == 64, "Requires 64-bit GMP limbs");
int main(void) { puts(gmp_version); return 0; }
EOF
    if "$compiler" "$work/probe.c" -lgmp -o "$work/probe" 2>/dev/null &&
        installed=$("$work/probe"); then
        printf 'System GMP %s is available. Pi 5 tuning will use a separate local build.\n' \
            "$installed" >&2
    else
        printf '%s\n' 'No usable system GMP development library found.' >&2
    fi

    tarball="$cache/$archive"
    if [ ! -f "$tarball" ] || ! archive_matches "$tarball"; then
        printf 'Downloading verified GMP %s source\n' "$gmp_version" >&2
        curl --fail --silent --show-error --location --retry 2 --connect-timeout 15 \
            --output "$work/$archive" "https://ftp.gnu.org/gnu/gmp/$archive"
        archive_matches "$work/$archive" || fail 'GMP source SHA-256 mismatch.'
        mv -- "$work/$archive" "$tarball"
    fi
    tar -xJf "$tarball" -C "$work"
    source="$work/gmp-$gmp_version"
    initial="$work/initial"
    final="$work/final"
    result="$work/result"
    mkdir -- "$initial" "$final" "$result"
    jobs=$(getconf _NPROCESSORS_ONLN)

    # Run GMP's own mul_n crossover tuning without the unrelated tuneup passes.
    awk '
        /^  tune_divrem_1 \(\);$/ { skip = 1; start++; print "  tune_mul_n ();" }
        /^  tune_jacobi_base \(\);$/ && skip { skip = 0; end++; next }
        !skip { print }
        END { if (start != 1 || end != 1) exit 1 }
    ' "$source/tune/tuneup.c" >"$work/tuneup.c" || fail 'Unexpected GMP tuneup source.'
    cp -- "$work/tuneup.c" "$source/tune/tuneup.c"

    build_step 'Configuring GMP for Cortex-A76' configure_gmp "$initial"
    build_step 'Building GMP for tuneup' make -C "$initial" -j "$jobs"
    # Build the tuner against the library just compiled for this Pi 5.
    build_step 'Building the GMP tuneup program' make -C "$initial/tune" -j "$jobs" tuneup
    parameters=$(readlink -f "$initial/gmp-mparam.h")
    case "$parameters" in "$source"/*) ;; *) fail 'Unexpected GMP parameter file path.' ;; esac

    printf 'Tuning GMP equal-width multiplication on CPU %s\n' "$CPU" >&2
    if ! (
        cd "$initial/tune"
        case "$max_frequency" in
            ''|*[!0-9]*) ;;
            *) export GMP_CPU_FREQUENCY="$((max_frequency * 1000))" ;;
        esac
        taskset -c "$CPU" ./tuneup -f 0 -p "$tune_precision"
    ) \
        >"$work/tuned.h" 2>"$work/tune.log"; then
        tail -n 40 "$work/tune.log" >&2
        fail 'GMP tuneup failed.'
    fi
    if ! grep -q 'Tuneup completed successfully' "$work/tuned.h" ||
        ! grep -q '^#define MUL_TOOM22_THRESHOLD ' "$work/tuned.h"; then
        fail 'GMP tuneup did not produce complete multiplication parameters.'
    fi

    # Keep stock defaults for macros that tuneup skipped, including FFT.
    awk '
        FNR == NR { if ($1 == "#define") tuned[$2] = 1; print; next }
        $1 == "#define" { block = 1; keep = !($2 in tuned) }
        block { if (keep) print; if ($0 !~ /\\$/) block = 0 }
    ' "$work/tuned.h" "$parameters" >"$result/gmp-mparam.h"
    cp -- "$result/gmp-mparam.h" "$parameters"
    build_step 'Configuring GMP with the tuned parameters' configure_gmp "$final"
    build_step 'Building the tuned static GMP library' make -C "$final" -j "$jobs"
    cp -- "$final/gmp.h" "$final/.libs/libgmp.a" "$work/tuning-identity" "$result/"
    (cd "$result" && sha256sum gmp.h libgmp.a gmp-mparam.h >SHA256SUMS)
    if [ -e "$tuned" ]; then mv -- "$tuned" "$work/invalid-cache"; fi
    mv -- "$result" "$tuned"
else
    printf 'Reusing the GMP %s build tuned for this Pi 5 configuration.\n' "$gmp_version" >&2
fi

printf '%s, CPU %s, governor %s\n' "$model" "$CPU" "$governor"
printf 'GMP %s, native equal-width multiplication tuning, %s\n' "$gmp_version" "$compiler_id"
parameters_sha=$(sha256sum "$tuned/gmp-mparam.h" | cut -d ' ' -f 1)
printf 'GMP tuning parameters SHA-256 %s\n' "$parameters_sha"
awk '/^#define MUL_TOOM22_THRESHOLD / {print "GMP Toom-2 crossover: " $3 " limbs"; exit}' \
    "$tuned/gmp-mparam.h"
printf '%8s %24s %10s\n' 'Bits' 'GMP cycles/call' 'Checks'
for bits in $bench_widths; do
    bench_size "$bits" -DBENCH_GMP -I "$tuned" "$tuned/libgmp.a"
done
