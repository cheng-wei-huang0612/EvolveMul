# Standalone checks and runners

Run the [generator](../generate_checktools.py) from the repository root after
changing a template, adding a package or changing a native archive selection.
Each package gets its own `top/do` and `top/common/run_checktools.c` so a copy
of `top/` can run by itself.

```sh
python3 scripts/generate_checktools.py
./scripts/genReadme.sh --dir=gf --dir=mull --recursive --write
python3 scripts/generate_checktools.py --check
./scripts/genReadme.sh --dir=gf --dir=mull --recursive --check
```

`genReadme.sh` checks the packaged copies against `opt/` and generates the
standalone README and `top/SHA256SUMS`. The 262144-, 524288- and 1048576-bit
packages keep their manifest in `top/common/SHA256SUMS`. The
[digest check](verify-archive.sh.in) verifies the default archive for the
requested CPU before executing it.

`--check` compares the generated contents and executable bits without writing
files. For full-width multiplication on Apple M4, put one byte-identical
`opt/` archive in each of `top/apple-m4-pcore/` and `top/apple-m4-ecore/`.
The generator verifies both copies, pins their SHA-256 digests in the
launchers and copies the [native harness](mull-m4/) into `top/common/m4/`.
Run `./do` or `CORE=ecore ./do` in the package on native Apple M4 macOS.

To run the Valgrind checks, use AArch64 Linux with Valgrind and its headers.
For example, to check the selected kernel and then every archived version
of the same operation, run

```sh
(
    cd gf/3t2p324m1/fp2/montmul/ulazy2p_ucano/batch4/top || exit 1
    ./do --checktools || exit "$?"
    for archive in ../opt/*.opt.*.s; do
        ./do --checktools "$archive" || exit "$?"
    done
)
```

## How the checks work

Both passes use Valgrind Memcheck. The [shared entry point](main.c.in)
verifies that undefined bits can be tracked. The [runner](checktools.sh.in)
returns status 99 for Valgrind errors. A failed arithmetic or input-preservation
comparison also stops the runner before native timing.

- `--memcheck` exposes only the valid ranges of the guarded buffers. A
  disjoint output starts undefined. An in-place output starts as a defined
  input. Every output bit must be defined after the call.
- `--ctgrind` uses `VALGRIND_MAKE_MEM_UNDEFINED` on the input data, including
  by-value scalars. Pointers and sizes remain public. The driver restores
  definedness before comparing results. This detects secret-dependent
  branches and memory addresses on the paths exercised.

## Extending the templates

The [integer driver](mull.c.in) checks products against the package's C
baseline through 131072 bits. The three larger packages use GMP `mpn_mul_n`.

The [field driver](field.c.in) uses the modulus and kernel declaration in
`common/field.h`. The package path determines the operation, extension
degree, lane count and coefficient ranges. The reference uses modular
doubling and addition, with modular halving for Montgomery results.
For lazy output, subtracting the modulus at most once before comparison
enforces both the residue and its upper bound.

When adding a field ABI, check its buffer sizes, alias rules and coefficient
order against the package README. The current Fp2 layouts store the real
coefficient first and use $i^2=-1$. Each batch contains four consecutive
elements. The generator copies any native archive validation into the
standalone runner so it also applies to check-only invocations.
