# CFGpreprocessor

Reorder AArch64 symbolic assembly before register allocation and window
scheduling. Each straight-line region gets its own dependency DAG. The
default search uses graph structure and symbolic register pressure only.
Python 3.10 or later is sufficient. The package runs without SLOTHY, a
compiler, third-party Python libraries or a repository checkout.

## Run

From the repository root, create a reordered copy and verify it by repeating
the same search.

```sh
src=aarch64/mull/512bits/sym/__18.sym.s
mkdir -p tmp
python3 -m CFGpreprocessor "$src" -o tmp/ordered.sym.s
python3 -m CFGpreprocessor "$src" --verify tmp/ordered.sym.s
python3 -m CFGpreprocessor --check aarch64/mull/768bits/sym/*.sym.s
```

The CLI also runs as `python3 /path/to/CFGpreprocessor/` or as
`cfgpreprocessor` after package installation. Omit `-o` to write assembly
to standard output. The CLI refuses to replace an existing output file.
`--check` runs the search and validation in memory. `--verify` compares a
fresh result byte for byte with a previous output. Use the same options
for both runs. A comment inside the first marked zone records the input
SHA-256, seed and settings.

## Search

The greedy pass ranks ready instructions by unweighted critical paths and
the points where independent chains join. If it exhausts a register bank,
a second pass protects the source order's temporary storage slots.
Annealing can then move a node earlier with its required predecessors or
later with its consumers, even across the full region. Both groups retain
their internal order. Every proposal respects the dependency DAG.

The graph score sums the reciprocal instruction distances of producer
and consumer pairs. It adds each term in edge order so that Python's
floating-point summation algorithm cannot change a tie during replay.
Adjacent dependent instructions cost more. The search
can accept temporary regressions and keeps the best feasible result.
With annealing enabled it also considers the input order. Neither bank's
peak symbolic live count may exceed its original peak.

| Option | Default | Meaning |
| --- | --- | --- |
| `--preset` | `gq1` | Select a greedy ranking from `gq1` through `gq6`. |
| `--seed` | `12` | Seed the ranking and annealing passes. |
| `--iterations` | `512` | Divide this many move attempts among zones by expanded instruction count. Use `0` for greedy only. |

## Optional scoring model

All four features are **off by default**. Each switch acts independently.
Only an explicitly enabled model adds an issue-time estimate to the
annealing score. The estimate uses a nominal four-instruction dispatch
group and heuristics from the Cortex-A76 experiments. Its units are search
costs. Measure the final executable separately on the target CPU.

| Switch | Enabled behavior | When omitted |
| --- | --- | --- |
| `--latency` | Use opcode and producer-consumer delays. | Uniform unit delay within the optional model. |
| `--contention` | Reserve shared execution units for competing operations. | No port reservations. |
| `--ooo` | Allow an independent instruction to issue before a stalled predecessor in program order. | Nondecreasing issue times. |
| `--rob N` | Admit another instruction after the entry N positions earlier retires in order. | No capacity bound. |

For example, compare latency alone with all four features enabled.
The model switches require a positive annealing budget.

```sh
python3 -m CFGpreprocessor "$src" --latency -o tmp/latency.sym.s
python3 -m CFGpreprocessor "$src" --latency --contention --ooo --rob 140 \
    --iterations 4096 --seed 59 -o tmp/modeled.sym.s
```

## Scope and checks

Use paired `slothy_zoneN_begin:` and `slothy_zoneN_end:` labels. Branches
and loop backedges stay outside the marked region. Surrounding code,
labels, constants and the ABI wrapper stay in place. `--block` handles
one unmarked basic block. The parser supports positional macros, explicit
memory tags, fixed offsets and local Q literals backed by four words in
`.rodata`. It rejects unknown instruction effects, internal control flow,
writeback addresses and unsupported scheduling annotations.

The preprocessor versions reused symbolic names, preserves destructive
updates and checks register views, NZCV, tag dependencies and overlapping
memory bytes. Different pointer definitions may alias. A separate replay
checks the permutation, operand producers and final writers before output.
The result remains symbolic. Physical register constraints, allocation,
post-scheduling validation and arithmetic tests belong downstream.

## Python API

```python
from CFGpreprocessor import Options, preprocess, reorder_block

ordered, zones = preprocess(source_text, Options(seed=7, iterations=2048))
body, zone = reorder_block("mul x3, x1, x2\nadd x4, x3, #1\n")
```

Each zone reports the zero-based source instruction indices in output
order after macro expansion, the moved count, pressure peaks, fallback
status and proposal budget. Run the tests from the parent directory.

```sh
python3 -B -m unittest discover -s CFGpreprocessor/tests
```
