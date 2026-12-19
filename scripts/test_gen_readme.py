"""Offline regression checks for the README and E-core selection workflows."""

from hashlib import sha256
from pathlib import Path
import re
import runpy
import shutil
import subprocess
import tempfile
import unittest
from unittest.mock import patch

from select_ecore import confirm


ROOT = Path(__file__).resolve().parent.parent


class M4RegisterTests(unittest.TestCase):
    loader = ROOT / "scripts/checktools/mull-m4/m4_kernel_image.py"

    def prepare(self, body, build):
        data = b".text\n.global mul256\nmul256:\n" + body + b"\nret\n"
        artifact = build / f"__0.opt.{sha256(data).hexdigest()[:16]}.s"
        artifact.write_bytes(data)
        return runpy.run_path(str(self.loader))["prepare_kernel"](artifact, build, 256, None)

    def test_forbidden_operands_stop_before_assembly(self):
        with tempfile.TemporaryDirectory() as directory, patch("subprocess.run") as assemble:
            for body in (b"mov x0, x29", b"mov W29, w0", b"ldr x1, [fp]",
                         b"stp x29, x30, [sp, #-16]!", b"mov x18, x1", b"mov w1, w18"):
                with self.subTest(body=body), self.assertRaises(ValueError):
                    self.prepare(body, Path(directory))
            assemble.assert_not_called()

    def test_only_gpr_operands_are_rejected(self):
        with tempfile.TemporaryDirectory() as directory, patch("subprocess.run") as assemble:
            assemble.side_effect = RuntimeError("reached assembler")
            with self.assertRaisesRegex(RuntimeError, "reached assembler"):
                self.prepare(b"/* x18 fp */ add v29.2d, v18.2d, v0.2d // reserved x29", Path(directory))

    def test_encoded_instruction_stops_before_linking(self):
        with tempfile.TemporaryDirectory() as directory, patch("subprocess.run") as assemble:
            with patch("subprocess.check_output", return_value=b"0: mov x29, x0"):
                with self.assertRaisesRegex(ValueError, "x29"):
                    self.prepare(b".inst 0xaa0003fd", Path(directory))
            assemble.assert_called_once()

    def test_all_standalone_m4_loaders_match(self):
        copies = list((ROOT / "aarch64/mull").glob("*bits/top/common/m4/m4_kernel_image.py"))
        self.assertTrue(copies)
        for path in copies:
            with self.subTest(path=path):
                self.assertEqual(path.read_bytes(), self.loader.read_bytes())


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

    def copy_architecture_tree(self):
        self.copy_package("aarch64/mull/256bits")
        self.copy_package("aarch64/gf/2p255m19/fp/modmadd")
        for folder in ("aarch64", "aarch64/mull", "aarch64/gf", "aarch64/gf/2p255m19",
                       "aarch64/gf/2p255m19/fp"):
            (self.root / folder / "README.md").write_text(f"# {Path(folder).name}\n")

    def test_old_package_paths_suggest_new_locations_without_writing(self):
        self.copy_architecture_tree()

        def snapshot():
            return {p: p.read_bytes() for p in self.root.rglob("*") if p.is_file()}

        before = snapshot()
        for old in ("mull", "mull/256bits", "gf", "gf/2p255m19/fp/modmadd"):
            with self.subTest(path=old):
                result = subprocess.run([self.script, f"--dir={old}", "--recursive", "--write"],
                                        cwd=self.root, capture_output=True, text=True)
                self.assertNotEqual(result.returncode, 0)
                self.assertIn(f"--dir=aarch64/{old}", result.stderr)
                self.assertEqual(snapshot(), before)

    def test_recursive_architecture_index_includes_both_package_trees(self):
        self.copy_architecture_tree()
        listing = self.generate("aarch64", "--list").stdout.splitlines()
        expected = [f"aggregate\taarch64/{path}README.md"
                    for path in ("", "mull/", "gf/", "gf/2p255m19/", "gf/2p255m19/fp/")]
        for package in ("mull/256bits", "gf/2p255m19/fp/modmadd"):
            expected.extend((f"implementation\taarch64/{package}/README.md",
                             f"top\taarch64/{package}/top/README.md"))
        self.assertCountEqual(listing, expected)
        self.generate("aarch64", "--write")
        index = (self.root / "aarch64/README.md").read_text()
        self.assertCountEqual([line for line in index.splitlines() if line.startswith("- ")],
                              ["- [`gf`](gf/README.md)", "- [`mull`](mull/README.md)"])
        self.generate("aarch64", "--check")

    def test_multiplication_readmes_keep_one_archive_table(self):
        for package in (ROOT / "aarch64/mull").glob("*bits"):
            with self.subTest(package=package.name):
                text = re.sub(r"<!--.*?-->", "", (package / "README.md").read_text(), flags=re.S)
                archive = text.split("## Archived assembly cycle counts\n", 1)[1]
                self.assertEqual(len(re.findall(r"^\| ---", archive, re.M)), 1)
                self.assertNotRegex(text, r"\b[0-9a-fA-F]{64}\b")
                self.assertNotRegex((package / "top/README.md").read_text(), r"\b[0-9a-fA-F]{64}\b")

    def test_repair_archive_scores_without_changing_selections(self):
        for folder, prefix in (("aarch64/mull/4096bits", "__24."), ("aarch64/mull/768bits", "__0.")):
            with self.subTest(package=folder):
                package = self.copy_package(folder)
                shutil.copytree(ROOT / folder / "opt", package / "opt", dirs_exist_ok=True)
                self.generate(package, "--write")
                readme = package / "README.md"
                standalone = package / "top/README.md"
                before = readme.read_text()
                self.assertEqual(before, (ROOT / folder / "README.md").read_text())
                selected = standalone.read_text()
                row, = (line for line in before.splitlines() if line.startswith(f"| [`{prefix}"))
                # Cover both a missing value and plausible but incorrect numbers.
                damaged = row.split(" | ", 1)[0] + " | — | 999.000 | 888.000 |"
                readme.write_text(before.replace(row, damaged))
                self.assertIn("+" + row, self.generate(package, "--check", 1).stdout)
                self.generate(package, "--write")
                self.assertEqual(readme.read_text(), before)
                self.assertEqual(standalone.read_text(), selected)
                self.generate(package, "--check")

    def assert_unmeasured_pi5_selection(self, package, archive):
        for path in (package / "README.md", package / "top/README.md"):
            text = path.read_text()
            row, = (line for line in text.splitlines() if line.startswith("| Cortex-A76 |"))
            self.assertIn(archive.name, row)
            self.assertTrue(row.endswith(" | — |"), row)
            self.assertNotIn("| Pi 5 Cortex-A76 (CPU", text)

    def test_history_cannot_supply_a_standalone_measurement(self):
        package = self.copy_package("aarch64/mull/256bits")
        runner = package / "top/cortex-a76/do"
        archive, = runner.parent.glob("*.opt.*.s")
        readme = package / "README.md"
        original, = (line for line in readme.read_text().splitlines()
                     if line.startswith(f"| [`{archive.name}`]"))
        runner.write_text(runner.read_text() + "\n# Different harness\n")
        self.generate(package, "--write")
        self.assert_unmeasured_pi5_selection(package, archive)
        self.assertIn(original, readme.read_text().splitlines())
        self.generate(package, "--check")

    def test_previous_pi5_selection_keeps_its_archived_measurement(self):
        folder = "aarch64/mull/768bits"
        package = self.copy_package(folder)
        runner = package / "top/cortex-a76/do"
        previous, = runner.parent.glob("__38.opt.*.s")
        replacement, = (ROOT / folder / "opt").glob("__0.opt.*.s")
        shutil.copy2(replacement, package / "opt")
        shutil.copy2(replacement, runner.parent)
        runner.write_text(runner.read_text().replace(previous.name, replacement.name))
        previous.unlink()
        self.generate(package, "--write")
        self.assert_unmeasured_pi5_selection(package, replacement)

        readme = package / "README.md"
        before = readme.read_text()
        row, = (line for line in before.splitlines() if line.startswith(f"| [`{previous.name}`]"))
        self.assertIn(" | 197.141 |", row)
        readme.write_text(before.replace(row, row.replace("197.141", "555.111")))
        self.assertIn("+" + row, self.generate(package, "--check", 1).stdout)
        self.generate(package, "--write")
        self.assertEqual(readme.read_text(), before)
        self.generate(package, "--check")

    def test_legacy_scores_require_the_full_archive_identity(self):
        folder = "aarch64/mull/768bits"
        package = self.copy_package(folder)
        source, = (ROOT / folder / "opt").glob("__0.opt.*.s")
        shutil.copy2(source, package / "opt")
        digest = sha256(source.read_bytes()).hexdigest()
        different = digest[:-1] + ("1" if digest[-1] == "0" else "0")
        scores = self.root / "docs/benchmarks/gen-readme-pi5-legacy.csv"
        header = scores.read_text().splitlines()[0]
        scores.write_text(f"{header}\n"
                          f"aarch64/mull/256bits,{source.name},{digest},111.000\n"
                          f"{folder},{source.name.replace('__0.', '__1.')},{digest},222.000\n"
                          f"{folder},{source.name},{different},333.000\n")
        readme = package / "README.md"
        before = readme.read_bytes()
        for mode in ("--check", "--write"):
            result = self.generate(package, mode, 1)
            self.assertIn("No saved measurement", result.stderr)
            self.assertIn(source.name, result.stderr)
            self.assertEqual(readme.read_bytes(), before)

    def test_missing_legacy_file_stops_archive_generation(self):
        folder = "aarch64/mull/768bits"
        package = self.copy_package(folder)
        shutil.copytree(ROOT / folder / "opt", package / "opt", dirs_exist_ok=True)
        self.generate(package, "--write")
        scores = self.root / "docs/benchmarks/gen-readme-pi5-legacy.csv"
        scores.unlink()
        # Listing targets and checking a standalone package do not need the archive table.
        self.generate(package, "--list")
        self.generate(package / "top", "--check")
        readme = package / "README.md"
        damaged = readme.read_text().replace("1,017.563", "999.333")
        self.assertNotEqual(readme.read_text(), damaged)
        readme.write_text(damaged)
        for mode in ("--check", "--write"):
            result = self.generate(package, mode, 1)
            self.assertIn(scores.name, result.stderr)
            self.assertEqual(readme.read_text(), damaged)

    def test_archive_link_repair_preserves_annotations(self):
        folder = "aarch64/mull/4096bits"
        package = self.copy_package(folder)
        shutil.copytree(ROOT / folder / "opt", package / "opt", dirs_exist_ok=True)
        self.generate(package, "--write")
        readme = package / "README.md"
        name, = (p.name for p in (package / "opt").glob("__24.opt.*.s"))
        link = f"[`{name}`](opt/{name})"
        before = readme.read_text().replace(link, link + " <!-- archive note -->")
        self.assertEqual(before.count(link), 1)
        for number in (23, 25):
            other, = (p.name for p in (package / "opt").glob(f"__{number}.opt.*.s"))
            for broken in (f"[`{other}`](opt/{name})", f"[`{name}`](opt/{other})",
                           f"[`{name}`](sym/{other})", f"[`{name}`](opt/missing.s)"):
                with self.subTest(link=broken):
                    readme.write_text(before.replace(link, broken))
                    self.assertIn(link, self.generate(package, "--check", 1).stdout)
                    self.generate(package, "--write")
                    self.assertEqual(readme.read_text(), before)
        # Swapping two destinations leaves two valid but conflicting interpretations.
        damaged = before.replace(f"](opt/{other})", "](placeholder)").replace(
            f"](opt/{name})", f"](opt/{other})").replace("](placeholder)", f"](opt/{name})")
        readme.write_text(damaged)
        for mode in ("--check", "--write"):
            self.assertIn("Cannot resolve archive link", self.generate(package, mode, 1).stderr)
            self.assertEqual(readme.read_text(), damaged)

    def test_malformed_archive_rows_are_not_kept_as_extra_rows(self):
        package = self.copy_package("aarch64/mull/256bits")
        readme = package / "README.md"
        archive, = (package / "top/cortex-a76").glob("*.opt.*.s")
        link = f"[`{archive.name}`](opt/{archive.name})"
        extra = "| [Reference](top/README.md) | — | — | — |"
        row, = (line for line in readme.read_text().splitlines() if line.startswith("| " + link))
        readme.write_text(readme.read_text().replace(row, row + "\n" + extra))
        self.generate(package, "--write")
        before = readme.read_text()
        self.assertIn(extra, before.splitlines())
        self.generate(package, "--check")
        for broken in (link.replace("](", "("), f"`{archive.name}`", archive.name):
            damaged = before.replace("| " + link, "| " + broken)
            readme.write_text(damaged)
            for mode in ("--check", "--write"):
                with self.subTest(cell=broken, mode=mode):
                    result = self.generate(package, mode, 1)
                    self.assertIn("Cannot resolve archive link", result.stderr)
                    self.assertEqual(readme.read_text(), damaged)

    def test_invalid_legacy_score_does_not_publish(self):
        package = self.copy_package("aarch64/mull/768bits")
        scores = self.root / "docs/benchmarks/gen-readme-pi5-legacy.csv"
        header, first, *_ = scores.read_text().splitlines()
        for invalid in (first.rsplit(",", 1)[0] + ",nan", first + "\n" + first,
                        first.replace(first.split(",")[2], "0" * 64)):
            with self.subTest(row=invalid):
                scores.write_text(f"{header}\n{invalid}\n")
                self.assertIn(scores.name, self.generate(package, "--write", 1).stderr)
                self.assertFalse((package / "top/README.md").exists())

    def test_runner_default_must_match_the_single_shell_glob(self):
        folder = "aarch64/gf/3t2p324m1/fp2/montsqr/ulazy2p_ucano/single"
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

    def test_embedded_runner_digests_match_the_default_archive(self):
        for folder, runners in (
            ("aarch64/mull/4096bits", ("cortex-a76/do", "apple-m4-pcore/do", "apple-m4-ecore/do")),
            ("aarch64/gf/2p255m19/fp/montmul/ucano_ucano/single", ("cortex-a76/do", "do")),
        ):
            package = self.copy_package(folder)
            top = package / "top"
            self.generate(package, "--write")
            before = (top / "README.md").read_bytes()
            for relative in runners:
                runner = top / relative
                original = runner.read_text()
                digest, = re.findall(r"[0-9a-f]{64}", original)
                wrong = digest[:-1] + ("0" if digest[-1] != "0" else "1")
                changes = [original.replace(digest, wrong)]
                if folder.startswith("aarch64/gf/"):
                    changes.append(original.replace('if [ "$name" = \'__', 'if [ "$name" = \'__9'))
                for changed in changes:
                    self.assertNotEqual(changed, original)
                    runner.write_text(changed)
                    for mode in ("--check", "--write"):
                        with self.subTest(folder=folder, runner=relative, mode=mode):
                            result = self.generate(package, mode, 1)
                            self.assertIn("Invalid default assembly SHA-256", result.stderr)
                            self.assertIn(str(runner), result.stderr)
                            self.assertEqual((top / "README.md").read_bytes(), before)
                runner.write_text(original)
            self.generate(package, "--check")

    def test_single_core_large_product(self):
        package = self.copy_package("aarch64/mull/262144bits")
        top = package / "top"
        self.generate(package, "--write")
        self.generate(package, "--check")
        self.assertFalse((top / "SHA256SUMS").exists())
        manifest = top / "common/SHA256SUMS"
        digest, name = manifest.read_text().strip().split("  ")
        self.assertEqual(sha256((top / name).read_bytes()).hexdigest(), digest)
        text = (top / "README.md").read_text()
        self.assertNotRegex(text, r"[0-9a-fA-F]{64}")
        self.assertIn("[`common/SHA256SUMS`](common/SHA256SUMS)", text)
        self.assertIn("\nsha256sum -c common/SHA256SUMS\n", text)
        self.assertIn("mpn_mul_n", text)
        self.assertIn("32,768", text)
        self.assertNotIn("Apple M4", text)
        manifest.write_text("stale\n")
        self.generate(package, "--check", 1)
        self.generate(package, "--write")
        self.assertEqual(manifest.read_text(), f"{digest}  {name}\n")

    def test_standalone_regeneration(self):
        for folder in ("aarch64/gf/27t2p500m1/fp2/montmul/ulazy2p_ucano/single", "aarch64/mull/256bits"):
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
