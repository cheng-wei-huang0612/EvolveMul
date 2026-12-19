#!/usr/bin/env python3
"""Generate standalone checks and the native multiplication runners."""

import argparse
from hashlib import sha256
import re
from pathlib import Path
from string import Template
from tempfile import TemporaryDirectory


SCRIPTS = Path(__file__).resolve().parent
ROOT = SCRIPTS.parent
AARCH64 = Path("aarch64")
MULL = AARCH64 / "mull"
GF = AARCH64 / "gf"
TEMPLATES = SCRIPTS / "checktools"
FIELD_OPERATIONS = {
    "modmul": "FIELD_MUL", "modmul_u64": "FIELD_MUL_U64",
    "modsqr": "FIELD_SQR", "modmadd": "FIELD_MADD",
}
# Map supported Montgomery variants to the input domain and output bound.
MONTGOMERY_RANGES = {
    "ucano_ucano": ("CANONICAL", False),
    "ulazy2p_ucano": ("BELOW_2P", False),
    "ulazy2p_ulazy2p": ("BELOW_2P", True),
    "ulazy384_ucano": ("FULL_RADIX", False),
}


def template(name):
    return (TEMPLATES / name).read_text(encoding="utf-8")


def package_files(package, source, runner, sources, archive_check="", valgrind_options="",
                  manifest="SHA256SUMS"):
    source = source.rstrip() + "\n\n" + template("main.c.in")
    checks = template("checktools.sh.in").replace("@CHECK_SOURCES@", sources)
    checks = checks.replace("@ARCHIVE_CHECK@\n", archive_check)
    checks = checks.replace("@VALGRIND_OPTIONS@", valgrind_options)
    verify = template("verify-archive.sh.in").replace("SHA256SUMS", manifest)
    runner = runner.replace("@VERIFY_ARCHIVE@", verify.rstrip())
    runner = runner.replace("@CHECKTOOLS@", checks.rstrip())
    yield package / "common/run_checktools.c", source.encode("utf-8"), 0o644
    yield package / "do", runner.encode("utf-8"), 0o755


def mull_m4_files(package, bits):
    """Keep each Apple package usable without the source tree or the other core."""
    for filename in ("m4_kernel_image.py", "benchmark_m4.c", "m4_pmu.h"):
        source = (TEMPLATES / "mull-m4" / filename).read_bytes()
        yield package / "common/m4" / filename, source, 0o644
    for core in ("pcore", "ecore"):
        target = package / f"apple-m4-{core}"
        files = list((ROOT / target).glob("*.opt.*.s"))
        if len(files) != 1:
            raise SystemExit(f"Expected one selected archive under {target}")
        artifact = files[0]
        archive = ROOT / package.parent / "opt" / artifact.name
        data = artifact.read_bytes()
        digest = sha256(data).hexdigest()
        if (not re.fullmatch(r"__\d+\.opt\." + digest[:16] + r"\.s", artifact.name)
                or artifact.is_symlink() or archive.read_bytes() != data):
            raise SystemExit(f"Invalid Apple M4 archive copy: {artifact}")
        runner = (template("mull-m4/do.in").replace("@BITS@", str(bits)).replace("@CORE@", core)
                  .replace("@ARCHIVE@", artifact.name).replace("@SHA256@", digest))
        yield target / "do", runner.encode("utf-8"), 0o755


def mull_files():
    driver = Template(template("mull.c.in"))
    runner = template("mull-do.sh")
    sources = ('-DBITS="$bits" -DFUNCTION="mul$bits" \\\n'
               '        common/run_checktools.c common/baseline.c')
    mull = ROOT / MULL
    widths = sorted(int(path.name.removesuffix("bits")) for path in mull.glob("*bits")
                    if path.is_dir() and path.name.removesuffix("bits").isdecimal())
    if not widths:
        raise SystemExit("No multiplication packages found under aarch64/mull/")
    for bits in widths:
        package = MULL / f"{bits}bits/top"
        common = ROOT / package / "common"
        if not (common / "baseline.c").is_file() or bits <= 0 or bits % 64:
            raise SystemExit(f"Invalid multiplication package: {package}")
        large = bits >= 262144
        reference = "schoolbook" if (common / "multiply.h").is_file() else f"mul{bits}_c"
        source = driver.substitute(bits=bits, limbs=bits // 64,
                                   reference="reference" if large else reference,
                                   storage="static " if large else "",
                                   oracle="GMP" if large else "quadratic")
        # Shorter translation blocks keep ARM64 Valgrind 3.24 within the
        # genSpill offset range for register-intensive assembly.
        options = "--vex-guest-max-insns=25 " if bits in (512, 65536) or bits >= 131072 else ""
        dispatch = template("mull-large-do.sh") if large else runner
        yield from package_files(package, source, dispatch.replace("@BITS@", str(bits)),
                                 sources + (" -lgmp" if large else ""),
                                 valgrind_options=options,
                                 manifest="common/SHA256SUMS" if large else "SHA256SUMS")
        if any((ROOT / package).glob("apple-m4-*core")):
            yield from mull_m4_files(package, bits)


def archive_validation(native, package):
    # Reuse the exact prefix and pinned-digest rules before executing assembly.
    # Some native runners only report the digest, with no filename restriction.
    if 'sha256sum "$artifact"' in native.splitlines():
        return ""
    start = re.search(r'^(?:name=\$\{artifact##\*/\}|SHA=\$\(sha256sum )', native, re.M)
    if start:
        checks, stop, _ = native[start.start():].partition("\nprintf ")
        if stop and "sha256sum" in checks and "compiler=" not in checks:
            return checks + "\n\n"
    raise SystemExit(f"Cannot find native archive validation in {package}/cortex-a76/do")


def field_driver(package, header, native):
    group, field, operation, *variant = package.parent.relative_to(GF).parts
    montgomery = operation in ("montmul", "montsqr")
    tower = field in ("fp6", "fp12")
    if tower:
        if (group != "bls12_m0xd201000000010000" or not montgomery
                or variant != ["ucano_ucano", "single"]):
            raise SystemExit(f"Unsupported extension field layout: {package}")
    elif field not in ("fp", "fp2"):
        raise SystemExit(f"Unsupported field: {package}")
    domain, lazy = "CANONICAL", False
    define = ""
    if montgomery:
        if len(variant) != 2 or variant[0] not in MONTGOMERY_RANGES:
            raise SystemExit(f"Unsupported Montgomery range: {package}")
        domain, lazy = MONTGOMERY_RANGES[variant[0]]
        variant = variant[1:]
    elif operation in FIELD_OPERATIONS:
        macro = FIELD_OPERATIONS[operation]
        if f"operation={macro}" in native.splitlines():
            define = f"#define FIELD_OPERATION {macro}\n"
        elif "#define FIELD_OPERATION " in header and f"#define FIELD_OPERATION {macro}" not in header.splitlines():
            raise SystemExit(f"Field operation mismatch: {package}")
    else:
        raise SystemExit(f"Unsupported field operation: {package}")
    if variant not in ([], ["single"], ["batch4"]):
        raise SystemExit(f"Unsupported batch layout: {package}")
    if (field == "fp2" or variant == ["batch4"]) and operation in ("modmul_u64", "modmadd"):
        raise SystemExit(f"Unsupported field ABI: {package}")

    # Headers expose one operation, either directly or via a preprocessor macro.
    kernels = re.findall(r"^void (\w+)\(", header, re.M)
    moduli = re.findall(r"^static const \w+ (modulus|MODULUS) =", header, re.M)
    if len(kernels) != 1 or len(moduli) != 1:
        raise SystemExit(f"Expected one kernel and one modulus: {package}/common/field.h")
    config = {
        "KERNEL": kernels[0], "PRIME": moduli[0],
        "WORD": int(operation == "modmul_u64"), "MADD": int(operation == "modmadd"),
        "SQUARE": int(operation in ("modsqr", "montsqr")), "FP2": int(field == "fp2"),
        "DEGREE": field[2:] if tower else "1 + CHECK_FP2",
        "LANES": 4 if variant == ["batch4"] else 1, "MONTGOMERY": int(montgomery),
        "INPUT_RANGE": domain, "LAZY_OUTPUT": int(lazy),
    }
    source = template("field.c.in").replace("@FIELD_OPERATION@\n", define)
    source = re.sub(r"@IF_TOWER@\n(.*?)@ELSE@\n(.*?)@END@\n",
                    lambda match: match[1 if tower else 2], source, flags=re.S)
    # Saturated fields without a spare top bit need the carry from a+b.
    bits = re.search(r"\bFIELD_BITS\s*=\s*(\d+)\b", header)
    limbs = re.search(r"\bFIELD_LIMBS\s*=\s*(\d+)\b", header)
    full_width = bits is not None and limbs is not None and int(bits[1]) == 64 * int(limbs[1])
    if full_width and (domain == "BELOW_2P" or lazy):
        raise SystemExit(f"A full-width coefficient cannot represent all of [0,2p): {package}")
    source = re.sub(r"@IF_FULL_WIDTH@\n(.*?)@ELSE@\n(.*?)@END@\n",
                    lambda match: match[1 if full_width else 2], source, flags=re.S)
    return re.sub(r"@(\w+)@", lambda match: str(config[match[1]]), source)


def field_files():
    shell = template("field-do.sh")
    for top in sorted((ROOT / GF).rglob("top")):
        if not top.is_dir():
            continue
        package = top.relative_to(ROOT)
        header = (top / "common/field.h").read_text(encoding="utf-8")
        native = (top / "cortex-a76/do").read_text(encoding="utf-8")
        source = field_driver(package, header, native)
        validation = archive_validation(native, package)
        directory = "common/artifacts" if "$runner_dir/../common/artifacts/" in native else "cortex-a76"
        runner = shell.replace("@ARCHIVE_DIR@", directory)
        apple_help = "This package has no Apple M4 runner. Use AArch64 Linux."
        if (top / "apple-m4-pcore/do").is_file():
            apple_help = ("On native Apple M4, ./do uses the P-core runner without Valgrind.\n"
                          "Use CORE=ecore ./do for the E-core runner when available.")
        help_lines = {
            "APPLE_HELP": apple_help,
            "HASH_HELP": "Use a hash-named __NUMBER.opt.DIGEST.s archive." if validation else "",
            "TEST_ONLY_HELP": "  TEST_ONLY=1      Skip native timing." if "TEST_ONLY" in native else "",
        }
        for key, line in help_lines.items():
            runner = runner.replace(f"@{key}@\n", line + "\n" if line else "")
        # Shorter translation blocks avoid an ARM64 genSpill assertion in
        # Valgrind 3.24 on long SIMD kernels with origin tracking enabled.
        yield from package_files(package, source, runner, "common/run_checktools.c",
                                 validation, valgrind_options="--vex-guest-max-insns=16 ")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true",
                        help="Report missing or stale generated files without writing")
    args = parser.parse_args()

    stale = False
    for relative, source, mode in (*mull_files(), *field_files()):
        target = ROOT / relative
        if (target.is_file() and target.read_bytes() == source
                and (target.stat().st_mode & 0o111) == (mode & 0o111)):
            continue
        if args.check:
            print(f"Missing or stale: {relative}")
            stale = True
            continue

        target.parent.mkdir(parents=True, exist_ok=True)
        with TemporaryDirectory(dir=target.parent) as workspace:
            temporary = Path(workspace) / "output"
            temporary.write_bytes(source)
            temporary.chmod(mode)
            temporary.replace(target)
        print(f"Generated {relative}")
    return int(stale)


if __name__ == "__main__":
    raise SystemExit(main())
