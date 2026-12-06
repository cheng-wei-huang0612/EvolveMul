#!/bin/sh
# Build pinned s2n-bignum routines and benchmark full-width products on Pi 5.
set -eu

. "$(dirname -- "$0")/bench-mul-common.sh"

revision=421518da1a826fff2e412254ae2be79ab61ac1cc
cache=${BENCH_S2N_CACHE:-"${XDG_CACHE_HOME:-$HOME/.cache}/EvolveMul/bench-s2n-bignum"}
mkdir -p -- "$cache"
cache=$(CDPATH= cd -- "$cache" && pwd)

exec 9>"$cache/.lock"
flock 9
work=$(mktemp -d "$cache/.work.XXXXXXXX")
trap 'rm -rf -- "$work"' EXIT
trap 'exit 1' HUP INT TERM

assembler_version=$(as --version)
printf '%s\n' 'Pi 5 s2n-bignum multiplication objects, cache format 1' \
    "$revision" "$compiler" "$compiler_version" "$assembler_version" >"$work/identity"
key=$(sha256sum "$work/identity" | cut -d ' ' -f 1)
built="$cache/$key"

valid_cache() {
    [ -s "$built/s2n-bignum.h" ] && [ -s "$built/libs2nbignum.a" ] &&
        cmp -s "$work/identity" "$built/identity" &&
        (cd "$built" && sha256sum --check --status SHA256SUMS)
}

if ! valid_cache; then
    source_repo=${S2N_BIGNUM_DIR:-"$root/extern/s2n-bignum"}
    if ! git -C "$source_repo" cat-file -e "$revision^{commit}" 2>/dev/null; then
        printf 'Fetching pinned s2n-bignum source %s\n' "$revision" >&2
        source_repo="$work/upstream.git"
        git init --bare --quiet "$source_repo"
        GIT_TERMINAL_PROMPT=0 git -C "$source_repo" fetch --quiet --depth=1 \
            https://github.com/awslabs/s2n-bignum.git "$revision"
        [ "$(git -C "$source_repo" rev-parse FETCH_HEAD)" = "$revision" ] ||
            fail 'Unexpected s2n-bignum revision.'
    fi

    source="$work/source"
    result="$work/result"
    mkdir -- "$source" "$result"
    git -C "$source_repo" archive --format=tar --output="$work/source.tar" "$revision"
    tar -xf "$work/source.tar" -C "$source"
    jobs=$(getconf _NPROCESSORS_ONLN)
    set -- generic/bignum_mul.o \
        fastmul/bignum_mul_4_8.o fastmul/bignum_mul_4_8_alt.o \
        fastmul/bignum_mul_8_16.o fastmul/bignum_mul_8_16_alt.o \
        fastmul/bignum_kmul_16_32.o fastmul/bignum_kmul_32_64.o
    printf '%s\n' 'Building s2n-bignum ARM64 multiplication routines' >&2
    if ! make -C "$source/arm" -j "$jobs" CC="$compiler" "$@" >"$work/build.log" 2>&1; then
        tail -n 40 "$work/build.log" >&2
        fail 'Building s2n-bignum failed.'
    fi
    (cd "$source/arm" && ar rcs "$result/libs2nbignum.a" "$@")
    cp -- "$source/include/s2n-bignum.h" "$work/identity" "$result/"
    (cd "$result" && sha256sum s2n-bignum.h libs2nbignum.a >SHA256SUMS)
    if [ -e "$built" ]; then mv -- "$built" "$work/invalid-cache"; fi
    mv -- "$result" "$built"
else
    printf '%s\n' 'Reusing the verified s2n-bignum build.' >&2
fi

printf '%s, CPU %s, governor %s\n' "$model" "$CPU" "$governor"
printf 's2n-bignum %s, %s\n' "$revision" "$compiler_id"
printf '%s samples of %s calls per implementation; pinned user-mode hardware cycles\n' "$REPS" "$CALLS"
printf '%8s %22s %24s %10s  %s\n' 'Bits' 'EvolveMul cycles/call' 's2n-bignum cycles/call' 'Checks' 'Selected s2n-bignum routine'
for bits in 256 512 768 1024 2048; do
    bench_size "$bits" -DBENCH_S2N -I "$built" "$built/libs2nbignum.a"
done
