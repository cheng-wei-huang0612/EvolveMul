# Standalone febls12_m0xd201000000010000_fp12_montmul

## ABI

AAPCS64 passes the buffer pointers in `x0` (`out`), `x1` (`a`), and `x2` (`b`).

```c
void febls12_m0xd201000000010000_fp12_montmul(uint64_t out[72], const uint64_t a[72], const uint64_t b[72]);
```

For the BLS12-381 seed $x$ = `-0xd201000000010000`, the base prime is
$p=(x-1)^2(x^4-x^2+1)/3+x$. The Montgomery radix is $R=2^{384}$.
The basis is $(1,u,v,uv,v^2,uv^2,w,uw,vw,uvw,v^2w,uv^2w)$ with $u^2=-1$, $v^3=1+u$, and $w^2=v$.
Each coefficient occupies six consecutive 64-bit limbs, least significant first.

### Preconditions

- Each buffer spans 576 bytes and is aligned to at least eight bytes.
  Inputs are readable and the output is writable. Each pair of buffers
  has identical start addresses or is disjoint.
- Each input coefficient is a canonical Montgomery residue in $[0,p)$.

### Postconditions

- For the stored inputs $A$ and $B$ at entry, the result is
  $ABR^{-1}$ in $\mathbb{F}_{p^{12}}$. Each output coefficient lies in $[0,p)$.
- The function writes the entire output and preserves input-only buffers
  and AAPCS64 callee-saved state.

## Selected assembly and benchmarks

| CPU | Runner | Selected assembly | Median cycles/call |
| --- | --- | --- | ---: |
| Cortex-A76 | [`cortex-a76/do`](cortex-a76/do) | [`__4.opt.5f3db0a627f030ed.s`](cortex-a76/__4.opt.5f3db0a627f030ed.s) | **7,203.415** |

## Run

Copy `top/` to use this package on its own. Run the commands from that
directory. [`./do`](do) selects Cortex-A76 on AArch64 Linux. With no assembly
path, it checks the selected archive against [`SHA256SUMS`](SHA256SUMS) before
running correctness and ABI checks and timing the kernel.

```sh
./do --help
./do
```

To test another assembly with the same ABI and arithmetic contract, pass its
path as the last argument. Relative paths start in this directory.

### AArch64 Linux

Use AArch64 Linux with Advanced SIMD, a POSIX shell, a GNU-compatible C11
compiler and assembler, Linux development headers, `awk` and `sha256sum`. The
selected assembly requires the Arm dot product extension (`FEAT_DotProd`) for
`UDOT`.

The native build uses `-O3 -std=c11 -Wall -Wextra -Werror -mcpu=cortex-a76`.
Set `CC` or `CPU_FLAGS` to override the compiler or CPU flags.

By default the runner tests 65,536 random inputs and times 31 samples of
200,000 calls on CPU 1. Set `CPU` to change the CPU affinity.

For alternate files, use `__NUMBER.opt.DIGEST.s` with 16 to 64 lowercase
hexadecimal digits from the start of the SHA-256. The runner checks the full
digest of the packaged file.

Use `TEST_ONLY=1 ./do` to run the checks without native timing.

To repeat the recorded Pi 5 workload, run

```sh
CPU=1 RANDOM_CASES=262144 REPS=31 CALLS=200000 ./do
```

When Valgrind and `valgrind/memcheck.h` are available, `./do` runs both checks
before native tests and timing. Otherwise it reports `SKIP` and continues. The
following Linux commands require Valgrind and run only the requested checks.

```sh
./do --checktools
./do --memcheck
./do --ctgrind
```

## Verification

### Correctness

The selected Cortex-A76 kernel uses a fixed stack frame of 8,192 bytes.

The independent reference uses radix-$2^{32}$ schoolbook multiplication,
ordinary modular reduction and the inverse of the Montgomery radix.
[`common/test.c`](common/test.c) checks boundary and deterministic random
inputs, exact aliases, buffer guards and input preservation. The ABI check
covers X19–X29 and D8–D15.

### Valgrind checks

[`common/run_checktools.c`](common/run_checktools.c) makes 1,424 calls per
mode. It tests all 5 alias patterns and both eight-byte alignments modulo 16
for each distinct buffer.

Each output coefficient must be below $p$ and match the reference modulo $p$.

`--memcheck` checks buffer bounds and output initialization. `--ctgrind` marks
all inputs secret to detect secret-dependent branches and memory addresses on
the paths exercised. Valgrind errors return exit status 99.

### Benchmark protocol

The Pi 5 benchmark counts pinned, unscaled user-mode hardware cycles with
`perf_event_open`. It includes call and loop overhead. Timing requires access
to the hardware counter.

The Pi 5 runner warms up each target with 20,000 calls and cycles through 256
deterministic operand sets with disjoint input and output buffers. It reports
empty-call overhead separately.

`REPS` sets the sample count (3–101) and `CALLS` sets the calls per sample (at
least 1,000). `RANDOM_CASES` controls the random part of the correctness suite.

| CPU | Samples | Calls per sample | Correctness cases |
| --- | ---: | ---: | ---: |
| Pi 5 Cortex-A76 (CPU 1) | 31 | 200,000 | 273,561 |
