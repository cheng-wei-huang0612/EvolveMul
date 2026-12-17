"""Screen and confirm Apple M4 E-core archives without editing a live package."""

from hashlib import sha256
from pathlib import Path
import shutil
import sys
from tempfile import TemporaryDirectory


ECORE = "apple-m4-ecore"
CLOSE_RATIO = 1.01

# The runner is independent of the winner, so every candidate has the same
# harness digest. The local manifest pins the default without embedding its
# filename in the program used for every benchmark.
_RUNNER = '''#!/bin/sh
set -eu
runner_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
if [ "$#" -eq 0 ]; then
    (cd "$runner_dir" && shasum -a 256 -c SHA256 >/dev/null)
    set -- "$runner_dir/$(cut -c 67- "$runner_dir/SHA256")"
fi
exec python3 -B "$runner_dir/../common/PROGRAM" --core ecore OPTIONS "$@"
'''


def runner_source(implementation: Path) -> str:
    common = implementation / "top/common"
    if (common / "benchmark_m4.py").is_file():
        program = "benchmark_m4.py"
        options = f"--standalone {implementation.name}"
    elif (common / "m4_kernel_image.py").is_file():
        program = "m4_kernel_image.py"
        options = "--benchmark"
    else:
        raise ValueError(f"No supported M4 harness in {common}")
    if '"ecore"' not in (common / program).read_text():
        raise ValueError(f"{common / program} needs E-core counter support before selection")
    return _RUNNER.replace("PROGRAM", program).replace("OPTIONS", options)


def manifest(archive: Path) -> str:
    return f"{sha256(archive.read_bytes()).hexdigest()}  {archive.name}\n"


def stage(work: Path, source: Path, seed: Path, archives: list[Path]):
    """Build an isolated, bootstrapped runner even if the E-core directory is absent."""
    shutil.copytree(source / "top/common", work / "top/common")
    (work / "opt").mkdir()
    for archive in archives:
        shutil.copyfile(archive, work / "opt" / archive.name)
    target = work / "top" / ECORE
    target.mkdir()
    (target / "do").write_text(runner_source(source))
    (target / "do").chmod(0o755)
    shutil.copyfile(seed, target / seed.name)
    (target / "SHA256").write_text(manifest(seed))


def confirm(candidates, measure, screen=None):
    """Keep the actual run with the middle median, including its own statistics."""
    if not candidates:
        raise ValueError("E-core selection requires at least one assembly")
    runs = {a: [screen[a] if screen is not None else measure(a)] for a in candidates}
    scores = {a: runs[a][0] for a in candidates}
    while True:
        order = sorted(candidates, key=lambda a: (scores[a]["median_cycles"], a.name))
        limit = scores[order[0]]["median_cycles"] * CLOSE_RATIO
        # Recompute the shortlist if an early leader slows down on confirmation.
        finalists = [a for i, a in enumerate(order) if len(runs[a]) == 1
                     and (i < 2 or scores[a]["median_cycles"] <= limit)]
        if len(candidates) == 1 or not finalists:
            return order[0], scores, runs
        for sequence in (reversed(finalists), finalists):
            for archive in sequence:
                runs[archive].append(measure(archive))
        for archive in finalists:
            scores[archive] = sorted(runs[archive], key=lambda row: row["median_cycles"])[1]


def select(implementation, seed, candidates, measure, *, screen=None):
    """Measure every candidate, then test the isolated winner via its default runner."""
    with TemporaryDirectory(prefix="evolvemul-ecore-") as tmp:
        work = Path(tmp) / implementation.name
        stage(work, implementation, seed, candidates)

        def trial(archive):
            print(f"Measuring {archive.name} on E-core", file=sys.stderr, flush=True)
            result = measure(work, work / "opt" / archive.name)
            if sha256(archive.read_bytes()).hexdigest() != result["sha256"]:
                raise ValueError(f"Assembly changed during measurement: {archive}")
            return result

        winner, scores, runs = confirm(candidates, trial, screen)
        target = work / "top" / ECORE
        if seed != winner:
            (target / seed.name).unlink()
            shutil.copyfile(winner, target / winner.name)
            (target / "SHA256").write_text(manifest(winner))
        check = trial(winner)
        for archive, trials in runs.items():
            digest = sha256(archive.read_bytes()).hexdigest()
            for row in trials:
                if row["sha256"] != digest or any(row[k] != check[k] for k in (
                    "harness_sha256", "repetitions", "calls", "correctness_cases",
                    "core", "backend", "compiler", "platform", "cpu_flags",
                )):
                    raise ValueError(f"Non-comparable E-core results for {archive}")
        print(f"Selected {winner.name} on E-core ({len(scores)} candidates, "
              f"{sum(len(v) > 1 for v in runs.values())} confirmed)", file=sys.stderr)
        return winner, scores, runs, check
