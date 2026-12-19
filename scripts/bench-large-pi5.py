"""Compare the three large Pi 5 kernels with the verified native library builds."""

import argparse
import hashlib
import os
from pathlib import Path
import shutil
import subprocess
import tempfile


ROOT = Path(__file__).resolve().parents[1]
WIDTHS = (262144, 524288, 1048576)
CACHE = Path(os.environ.get("XDG_CACHE_HOME", Path.home() / ".cache")) / "EvolveMul"
S2N_REVISION = "421518da1a826fff2e412254ae2be79ab61ac1cc"
GMP_SOURCE = "a3c2b80201b89e68616f4ad30bc66aee4927c3ce50e33929ca819d5c43538898"


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def cached_build(parent, identity_file, fields, files):
    # Use the same keys as bench-gmp.sh and bench-s2n-bignum.sh.
    identity = ("\n".join(fields) + "\n").encode()
    directory = parent / hashlib.sha256(identity).hexdigest()
    if not directory.is_dir() or (directory / identity_file).read_bytes() != identity:
        raise SystemExit(f"Missing matching Pi 5 build at {directory}")
    manifest = "".join(f"{sha(directory / name)}  {name}\n" for name in files)
    if manifest != (directory / "SHA256SUMS").read_text():
        raise SystemExit(f"Invalid build checksums at {directory}")
    print(manifest, end="", flush=True)
    return directory


def libraries(cc):
    model = Path("/proc/device-tree/model").read_bytes().rstrip(b"\0").decode()
    freq = Path("/sys/devices/system/cpu/cpu1/cpufreq")
    governor = (freq / "scaling_governor").read_text().strip()
    limit = (freq / "scaling_max_freq").read_text().strip()
    if not model.startswith("Raspberry Pi 5") or (governor, limit) != ("performance", "2400000"):
        raise SystemExit("Use Pi 5 CPU 1 at 2.4 GHz with the performance governor")
    version = subprocess.check_output([cc, "--version"], text=True).rstrip("\n")
    assembler = subprocess.check_output(["as", "--version"], text=True).rstrip("\n")
    print(model, "CPU 1", governor, limit, "kHz", version.splitlines()[0])
    gmp = cached_build(Path(os.environ.get("BENCH_GMP_CACHE", CACHE / "bench-gmp")),
                       "tuning-identity", [
                           "Pi 5 GMP equal-width multiplication tuning, static build, cache format 2",
                           model, "1", governor, limit, cc, version, GMP_SOURCE,
                           "-O3 -std=gnu11 -mcpu=cortex-a76", "100000",
                       ], ["gmp.h", "libgmp.a", "gmp-mparam.h"])
    s2n = cached_build(Path(os.environ.get("BENCH_S2N_CACHE", CACHE / "bench-s2n-bignum")),
                       "identity", [
                           "Pi 5 s2n-bignum multiplication objects, cache format 1",
                           S2N_REVISION, cc, version, assembler,
                       ], ["s2n-bignum.h", "libs2nbignum.a"])
    return gmp, s2n


def inputs(bits):
    """Independently compute full products for the bench-mul.c input sequence."""
    size = bits // 8
    mask = (1 << 64) - 1
    state = 0x243F6A8885A308D3

    def word():
        nonlocal state
        state ^= (state << 13) & mask
        state ^= state >> 7
        state ^= (state << 17) & mask
        return state.to_bytes(8, "little")

    def case(a, b):
        product = int.from_bytes(a, "little") * int.from_bytes(b, "little")
        return a + b + product.to_bytes(2 * size, "little")

    maximum = b"\xff" * size
    for x in (bytes(size), (1).to_bytes(size, "little"), maximum):
        yield case(x, maximum)
    for _ in range(256):
        a, b = bytearray(), bytearray()
        for _ in range(bits // 64):
            a.extend(word())
            b.extend(word())
        yield case(a, b)


def run(bits, cc, gmp, s2n):
    root = ROOT / "aarch64/mull" / f"{bits}bits"
    top = root / "top"
    artifact, = (top / "cortex-a76").glob("*.opt.*.s")
    digest = sha(artifact)
    expected = f"{digest}  cortex-a76/{artifact.name}\n"
    if (expected != (top / "common/SHA256SUMS").read_text()
            or digest != sha(root / "opt" / artifact.name)):
        raise SystemExit(f"Unverified assembly for {bits} bits")
    print(bits, artifact.name, digest, flush=True)
    with tempfile.TemporaryDirectory(prefix="large-pi5-") as work:
        binary = Path(work) / "bench"
        subprocess.run([cc, "-O3", "-std=c11", "-D_GNU_SOURCE", "-Wall", "-Wextra", "-Werror",
                        "-mcpu=cortex-a76", f"-DBITS={bits}", f"-DKERNEL=mul{bits}",
                        "-I", gmp, "-I", s2n, ROOT / "scripts/bench-large-pi5.c", artifact,
                        gmp / "libgmp.a", s2n / "libs2nbignum.a", "-o", binary], check=True)
        with subprocess.Popen([binary], stdin=subprocess.PIPE) as child:
            with child.stdin as stream:
                for data in inputs(bits):
                    stream.write(data)
            if child.wait():
                raise SystemExit(f"Benchmark failed at {bits} bits")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("bits", nargs="*", type=int, help="262144, 524288 or 1048576 (default all)")
    args = parser.parse_args()
    if any(bits not in WIDTHS for bits in args.bits):
        parser.error("Only 262144, 524288 and 1048576 bits are supported")
    os.sched_setaffinity(0, {1})
    compiler = shutil.which(os.environ.get("CC", "cc"))
    if not compiler:
        raise SystemExit("A native AArch64 C compiler is required")
    builds = libraries(compiler)
    for width in args.bits or WIDTHS:
        run(width, compiler, *builds)
