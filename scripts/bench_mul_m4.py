"""Benchmark full-width products with the native Apple M4 PMU."""

import argparse
import fcntl
import os
from pathlib import Path
import platform
import hashlib
import re
import subprocess as sp
import sys
import tempfile

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent
M4 = HERE / "checktools" / "mull-m4"
sys.path.insert(0, str(M4))
from m4_kernel_image import CALLS, CC, FLAGS, POLICY, prepare_kernel, verify_image


def build_s2n(work, revision):
    repo = os.environ.get("S2N_BIGNUM_DIR", ROOT / "extern/s2n-bignum")
    if not revision or not re.fullmatch("[0-9a-f]{40}", revision):
        raise ValueError("Use bench-s2n-bignum.sh to select the pinned revision.")
    if sp.run(["git", "-C", repo, "cat-file", "-e", revision + "^{commit}"],
              stderr=sp.DEVNULL).returncode:
        raise ValueError(f"Set S2N_BIGNUM_DIR to a clone containing {revision}")
    archive = work / "s2n.tar"
    sp.run(["git", "-C", repo, "archive", "--format=tar", "-o", archive, revision,
            "include", "arm/generic/bignum_mul.S", "arm/fastmul"], check=True)
    sp.run(["tar", "-xf", archive, "-C", work], check=True)
    print(f"s2n-bignum {revision}", flush=True)
    return ["-I", work / "include"], []


def gmp_paths(core):
    prefix = os.environ.get(f"GMP_{core.upper()}_PREFIX") or os.environ.get(
        "GMP_PREFIX", "/opt/homebrew/opt/gmp")
    prefix = Path(prefix).resolve()
    include, lib = prefix / "include", prefix / "lib/libgmp.a"
    if not lib.is_file() and (prefix / "libgmp.a").is_file():
        include, lib = prefix, prefix / "libgmp.a"
    if not (include / "gmp.h").is_file() or not lib.is_file():
        raise ValueError(f"Set GMP_{core.upper()}_PREFIX to a static GMP installation")
    print(f"{core} GMP {lib} (prebuilt, no retuning)", flush=True)
    return ["-I", include], [lib]


def candidates(bits):
    if bits in (256, 512):
        fixed = f"bignum_mul_{bits // 64}_{bits // 32}"
        yield fixed, []
        yield fixed + "_alt", []
    if bits in (1024, 2048):
        yield f"bignum_kmul_{bits // 64}_{bits // 32}", ["-DKARATSUBA"]
    yield "bignum_mul", ["-DGENERIC"]


def selected(bits, core):
    top = ROOT / "aarch64/mull" / f"{bits}bits" / "top"
    directory = top / f"apple-m4-{core}"
    artifact, = directory.glob("*.opt.*.s")
    digest = hashlib.sha256(artifact.read_bytes()).hexdigest()
    entry = f"{digest}  {artifact.relative_to(top)}"
    if entry not in (top / "SHA256SUMS").read_text().splitlines():
        raise ValueError(f"Unverified selection: {artifact}")
    return artifact, digest


def compile_case(work, core, bits, calls, name, flags, include, libs):
    exe = work / "bench"
    target = ["-DM4_E_CORE"] if core == "ecore" else []
    image = None
    if "-DBENCH_EVOLVEMUL" in flags:
        artifact, digest = selected(bits, core)
        image = prepare_kernel(artifact, work, bits, digest)
        libs = [work / "entry.o"]
    elif "-DBENCH_GMP" not in flags:
        folder = "generic" if name == "bignum_mul" else "fastmul"
        obj = work / f"{name}.o"
        if not obj.exists():
            sp.run([CC, "-arch", "arm64", "-mcpu=apple-m4", *include, "-c",
                    work / "arm" / folder / f"{name}.S", "-o", obj], check=True)
        libs = [obj]
    ref = "schoolbook" if bits >= 4096 else f"mul{bits}_c"
    baseline = ROOT / "aarch64/mull" / f"{bits}bits" / "top" / "common" / "baseline.c"
    sp.run([CC, *FLAGS, *target, *include, *flags, f"-DBITS={bits}", f"-DFUNCTION=mul{bits}",
            f"-DPRODUCT_ENTRY={name}", f"-DREFERENCE={ref}", f"-DCALLS={calls}",
            HERE / "bench-mul-m4.c", baseline, *libs, "-o", exe], check=True)
    if image is not None:
        verify_image(exe, image)
    return exe


def measure(exe, core, reps, calls):
    env = dict(os.environ, REPS=str(reps), LC_ALL="C")
    for _ in range(4):
        result = sp.run(["/usr/sbin/taskpolicy", *POLICY[core], exe], env=env,
                        stdout=sp.PIPE, text=True)
        if result.returncode == 75:
            continue
        result.check_returncode()
        header = f"backend={core[0].upper()}-core PMU (thread_selfcounts) reps={reps} calls={calls} "
        if not result.stdout.startswith(header):
            raise ValueError("Missing target-core PMU result")
        values = dict(re.findall(r"([\w-]+)=([\da-f]+)\b", result.stdout))
        fields = ("cycles", "instructions", "p10", "p90", "chunks", "rejected-core", "rejected-retired")
        row = {key: int(values[key]) for key in fields}
        if not 0 < row["p10"] <= row["cycles"] <= row["p90"] or row["instructions"] <= 0:
            raise ValueError("Invalid PMU counters")
        return dict(row, checksum=values["checksum"], reps=reps, calls=calls)
    raise RuntimeError(f"Could not collect a clean {core} panel")


def main():
    command = {"gmp": "bench-gmp.sh", "s2n": "bench-s2n-bignum.sh", "evm": "bench-evolvemul.sh"}.get(
        sys.argv[1] if len(sys.argv) > 1 else "")
    parser = argparse.ArgumentParser(prog=command, description=__doc__, epilog=(
        "Set REPS (3-101) or CALLS (at least 256) to override the sample budget. "
        "Full runs cover 256 pairs. At 131072 bits --quick uses the first 16 pairs. "
        "GMP_PREFIX or GMP_PCORE_PREFIX and GMP_ECORE_PREFIX select prebuilt static GMP. "
        "S2N_BIGNUM_DIR selects a local Git clone containing the pinned revision."))
    parser.add_argument("library", choices=["gmp", "s2n", "evm"], help=argparse.SUPPRESS)
    parser.add_argument("--core", choices=[*POLICY, "both"], default="both")
    parser.add_argument("--quick", action="store_true", help="use 5 samples instead of 51")
    parser.add_argument("bits", nargs="*", type=int, metavar="BITS")
    args = parser.parse_intermixed_args()
    if (platform.system(), platform.machine()) != ("Darwin", "arm64"):
        parser.error("Run on native Apple M4 macOS.")
    if any(b not in CALLS for b in args.bits):
        parser.error("Supported widths: " + " ".join(map(str, CALLS)))
    reps = int(os.environ.get("REPS", 5 if args.quick else 51))
    if not 3 <= reps <= 101 or not 256 <= int(os.environ.get("CALLS", 256)) <= 10**9:
        parser.error("Expected 3-101 samples and 256-1000000000 calls.")
    cores = POLICY if args.core == "both" else [args.core]
    with tempfile.TemporaryDirectory(prefix="mull-bench-") as tmp, \
            open("/tmp/evolvemul-wide-m4.lock", "a") as lock:
        work = Path(tmp)
        paths = ([], [])
        if args.library == "s2n":
            paths = build_s2n(work, os.environ.get("S2N_REVISION"))
        elif args.library == "gmp":
            builds = {core: gmp_paths(core) for core in cores}
        print("Core      Bits   Median PMU cycles/call   Checks   Reps    Calls   Routine", flush=True)
        for bits in args.bits or CALLS:
            default = 16 if bits == 131072 and args.quick else CALLS[bits]
            calls = int(os.environ.get("CALLS", default))
            checksum = None
            for core in cores:
                choices = candidates(bits)
                if args.library == "gmp":
                    paths = builds[core]
                    choices = [("mpn_mul_n", ["-DBENCH_GMP"])]
                elif args.library == "evm":
                    choices = [(f"mul{bits}", ["-DBENCH_EVOLVEMUL"])]
                results = []
                for name, flags in choices:
                    exe = compile_case(work, core, bits, calls, name, flags, *paths)
                    fcntl.flock(lock, fcntl.LOCK_EX)
                    try:
                        row = measure(exe, core, reps, calls)
                    finally:
                        fcntl.flock(lock, fcntl.LOCK_UN)
                    cycles, value = row["cycles"] / calls, row["checksum"]
                    if checksum is not None and checksum != value:
                        raise ValueError(f"{bits}-bit checksum mismatch")
                    checksum = value
                    results.append((cycles, name))
                    print(f"{core} {bits} {name} {cycles:.6f} checksum={value}", file=sys.stderr)
                best, routine = min(results)
                print(f"{core} {bits:8} {best:24.3f} {259:8} {reps:6} {calls:8}   {routine}", flush=True)


if __name__ == "__main__":
    try:
        main()
    except (OSError, ValueError, RuntimeError, sp.CalledProcessError) as error:
        sys.exit(str(error))
