"""Offline regression checks for the README and E-core selection workflows."""

from hashlib import sha256
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest

from select_ecore import confirm


ROOT = Path(__file__).resolve().parent.parent


class SelectionTests(unittest.TestCase):
    def test_recheck_both_leaders_and_all_close_candidates(self):
        a, b, c, d = map(Path, "abcd")
        samples = {a: [100, 102, 101], b: [100.5, 100.2, 101],
                   c: [101, 98, 99], d: [110]}
        order = []

        def measure(path):
            order.append(path)
            return {"median_cycles": samples[path].pop(0), "run": len(order)}

        winner, scores, _ = confirm(list(samples), measure)
        self.assertEqual(order, [a, b, c, d, c, b, a, a, b, c])
        self.assertEqual(winner, c)
        self.assertEqual(scores[c], {"median_cycles": 99, "run": 10})

    def test_a_late_leader_must_also_be_confirmed(self):
        a, b, c = map(Path, "abc")
        samples = {a: [100, 106, 107], b: [101, 105, 106], c: [102, 109, 109]}
        winner, _, runs = confirm(list(samples), lambda p: {"median_cycles": samples[p].pop(0)})
        self.assertEqual(winner, b)
        self.assertEqual(len(runs[c]), 3)

    def test_empty_and_singleton(self):
        with self.assertRaises(ValueError):
            confirm([], self.fail)
        only = Path("only")
        winner, _, runs = confirm([only], lambda p: {"median_cycles": 5})
        self.assertEqual(winner, only)
        self.assertEqual(len(runs[only]), 1)


class PackageTests(unittest.TestCase):
    """Use a private checkout with only the selected assemblies and no hardware."""

    def setUp(self):
        directory = tempfile.TemporaryDirectory()
        self.addCleanup(directory.cleanup)
        self.root = Path(directory.name)
        self.script = self.root / "scripts/genReadme.sh"
        self.script.parent.mkdir()
        for source in (ROOT / "scripts").glob("*.py"):
            shutil.copyfile(source, self.script.parent / source.name)
        shutil.copy2(ROOT / "scripts/genReadme.sh", self.script)
        records = self.root / "docs/benchmarks"
        records.mkdir(parents=True)
        for source in (ROOT / "docs/benchmarks").glob("gen-readme-*.csv"):
            shutil.copyfile(source, records / source.name)

    def generate(self, package, mode, code=0):
        result = subprocess.run([self.script, "--dir", package, "--recursive", mode],
                                capture_output=True, text=True, cwd=self.root)
        self.assertEqual(result.returncode, code, result.stderr or result.stdout[:500])
        return result

    def copy_package(self, folder):
        package = self.root / folder
        top = package / "top"
        (package / "sym").mkdir(parents=True)
        (package / "opt").mkdir()
        shutil.copyfile(ROOT / folder / "README.md", package / "README.md")
        shutil.copytree(ROOT / folder / "top", top,
                        ignore=shutil.ignore_patterns("README.md", "SHA256SUMS"))
        for copy in top.glob("*/*.opt.*.s"):
            shutil.copyfile(copy, package / "opt" / copy.name)
        return package

    def test_runner_default_must_match_the_single_shell_glob(self):
        folder = "gf/3t2p324m1/fp2/montsqr/ulazy2p_ucano/single"
        package = self.copy_package(folder)
        top = package / "top"
        directory = top / "apple-m4-pcore"
        # Multiple CPUs may select the same archive. Always add a distinct file.
        other = next(p for p in sorted((ROOT / folder / "opt").glob("*.opt.*.s"))
                     if not (directory / p.name).exists())
        # The P-core default uses ../apple-m4-pcore/. Hidden files do not
        # participate in the shell glob, even when their suffix matches.
        (directory / ".backup.opt.tmp.s").touch()
        self.generate(package, "--write")
        self.generate(package, "--check")
        for name in (other.name, "backup.opt.tmp.s"):
            with self.subTest(extra=name):
                extra = directory / name
                shutil.copyfile(other, extra)
                self.assertIn("Expected one selected assembly", self.generate(package, "--check", 1).stderr)
                extra.unlink()

        # A different CPU's valid archive does not match what top/do verifies.
        linux = next((top / "cortex-a76").glob("*.opt.*.s"))
        (directory / "do").write_text(f'artifact="$runner_dir/../cortex-a76/{linux.name}"\n')
        self.assertIn("Runner default", self.generate(package, "--check", 1).stderr)

    def test_standalone_regeneration(self):
        for folder in ("gf/27t2p500m1/fp2/montmul/ulazy2p_ucano/single", "mull/256bits"):
            with self.subTest(package=folder):
                package = self.copy_package(folder)
                top = package / "top"
                self.generate(package, "--write")
                self.generate(package, "--check")
                readme = top / "README.md"
                text = readme.read_text()
                self.assertEqual([line for line in text.splitlines() if line.startswith("## ")],
                                 ["## ABI", "## Selected assembly and benchmarks", "## Run", "## Verification"])
                self.assertNotIn("Full SHA-256", text)
                manifest = (top / "SHA256SUMS").read_text().splitlines()
                self.assertEqual(len(manifest), 3)
                for line in manifest:
                    digest, name = line.split("  ")
                    self.assertEqual(sha256((top / name).read_bytes()).hexdigest(), digest)
                    self.assertIn(f"]({name})", text)
                    self.assertNotIn(digest, text)
                readme.write_text("stale\n")
                self.generate(package, "--check", 1)
                self.generate(package, "--write")
                self.assertEqual(readme.read_text(), text)
                (top / name).write_bytes(b"invalid")
                self.assertIn("SHA-256", self.generate(package, "--write", 1).stderr)
                self.assertEqual(readme.read_text(), text)


if __name__ == "__main__":
    unittest.main()
