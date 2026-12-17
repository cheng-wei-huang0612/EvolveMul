"""Standalone regression tests. Run from the parent of CFGpreprocessor."""

from itertools import permutations, product
from pathlib import Path
import subprocess
import sys
from tempfile import TemporaryDirectory
import unittest
from unittest.mock import patch

from CFGpreprocessor import Options, preprocess, reorder_block
from CFGpreprocessor.aarch64 import audit, decode, dependencies, versioned
from CFGpreprocessor.model import IssueModel
from CFGpreprocessor.order import PRESETS, move


CHAINS = """    mul x3, x1, x2
    add x4, x3, #1
    add x5, x4, #1
    mul x6, x1, x2
    add x7, x6, #1
    add x8, x7, #1
"""
START = ".Lloop:\nslothy_zone8_begin:\n"
END = "slothy_zone8_end:\n    b.ne .Lloop\n    ret\n"
SOURCE = START + CHAINS + END


def graph(*lines):
    return dependencies(versioned([decode(line) for line in lines]))[0]


class SearchTests(unittest.TestCase):
    def test_annealing_replays_sequential_edge_costs(self):
        # A rounded tie changes whether annealing draws a random number.
        # Use the order obtained with left-to-right addition on Python 3.11.
        body = """add x3, x2, x1
add x4, x2, x3
add x5, x1, x1
add x6, x3, x3
add x7, x6, x3
add x8, x1, x4
add x9, x8, x6
"""
        _, zone = reorder_block(body, Options(seed=12, iterations=192))
        self.assertEqual(zone.order, (0, 2, 1, 3, 5, 4, 6))

    def test_moves_in_both_directions(self):
        # Two independent three-node chains. Try all 20 legal orders and
        # every possible pair of source and destination positions.
        parents = [set(), {0}, {1}, set(), {3}, {4}]
        users = [{1}, {2}, set(), {4}, {5}, set()]
        self.assertEqual(move(list(range(6)), 4, 1, parents, users), [0, 3, 4, 1, 2, 5])
        self.assertEqual(move([0, 3, 4, 1, 5, 2], 2, 5, parents, users), [0, 3, 1, 2, 4, 5])

        def valid(order):
            return all(parents[node] <= set(order[:i]) for i, node in enumerate(order))

        for order in filter(valid, permutations(range(6))):
            for a, b in product(range(6), repeat=2):
                trial = move(list(order), a, b, parents, users)
                if trial is not None:
                    self.assertEqual(sorted(trial), list(range(6)))
                    self.assertTrue(valid(trial))

    def test_annealing_keeps_a_feasible_best(self):
        def cost(zone):
            positions = [zone.order.index(i) for i in range(6)]
            return sum(1 / (positions[i] - positions[i - 1]) for i in (1, 2, 4, 5))

        improved = False
        for seed in range(12):
            greedy = reorder_block(CHAINS, Options(iterations=0, seed=seed))[1]
            best = reorder_block(CHAINS, Options(iterations=192, seed=seed))[1]
            self.assertLessEqual(cost(best), cost(greedy))
            improved |= cost(best) < cost(greedy)
        self.assertTrue(improved)

    def test_pressure_guard(self):
        body = """mul x<a>, x1, x2
mul x<b>, x1, x2
add x3, x<a>, x<b>
add x<c>, x1, x2
add x<d>, x1, x2
add x6, x<c>, x<d>"""
        used_guard = False
        for preset, seed in product(PRESETS, range(5)):
            _, report = reorder_block(body, Options(preset=preset, seed=seed, iterations=64))
            used_guard |= report.guarded
            self.assertEqual(report.original_peak["x"], 2)
            self.assertLessEqual(report.scheduled_peak["x"], 2)
        self.assertTrue(used_guard)


class ModelTests(unittest.TestCase):
    def test_default_has_no_model_or_opcode_costs(self):
        self.assertFalse(Options().modeled)
        with patch.object(IssueModel, "__init__", side_effect=AssertionError("unexpected timing")):
            first, reports = preprocess(SOURCE)
            other = preprocess(SOURCE.replace("mul ", "add "))[1]
        self.assertEqual(reports, other)
        self.assertIn("latency=0 contention=0 ooo=0 rob=off", first)

    def test_each_switch_is_independent(self):
        ops = [decode(line) for line in CHAINS.splitlines()]
        data = dependencies(ops)[-1]

        def cost(**kw):
            return IssueModel(ops, data, Options(**kw))(range(len(ops)))

        baseline = cost()
        self.assertGreater(cost(latency=True), baseline)
        self.assertLess(cost(ooo=True), baseline)
        self.assertGreater(cost(rob=1), baseline)
        independent = [decode(f"mul x{i}, x1, x2") for i in range(3, 7)]
        raw = dependencies(independent)[-1]
        plain = IssueModel(independent, raw, Options())
        limited = IssueModel(independent, raw, Options(contention=True))
        self.assertGreater(limited(range(4)), plain(range(4)))
        with patch("CFGpreprocessor.model._kind", side_effect=AssertionError("opcode lookup")):
            cost(ooo=True, rob=2)
        with patch("CFGpreprocessor.model._gap", side_effect=AssertionError("latency lookup")):
            cost(contention=True, ooo=True, rob=4)

    def test_all_combinations_are_repeatable(self):
        for flags in product((False, True), repeat=4):
            latency, contention, ooo, rob = flags
            opt = Options(
                latency=latency,
                contention=contention,
                ooo=ooo,
                rob=3 if rob else None,
                seed=317,
                iterations=50,
            )
            result, reports = preprocess(SOURCE, opt)
            self.assertEqual((result, reports), preprocess(SOURCE, opt))
            self.assertTrue(result.startswith(START))
            self.assertTrue(result.endswith(END))
            self.assertEqual(reports[0].number, 8)
            with self.assertRaises(ValueError):
                preprocess(result)

    def test_invalid_settings(self):
        for kw in [
            {"iterations": -1},
            {"rob": 0},
            {"rob": -1},
            {"latency": "no"},
            {"preset": "other"},
            {"iterations": 0, "ooo": True},
        ]:
            with self.subTest(kw=kw), self.assertRaises(ValueError):
                preprocess(SOURCE, Options(**kw))


class AssemblyTests(unittest.TestCase):
    def test_flags_and_register_views(self):
        p = graph(
            "cmp x0, #1",
            "ccmp x2, x1, #0, eq",
            "cset w3, cs",
            "adds x4, x3, xzr",
            "adcs x5, x2, x3",
            "adc x6, x2, x3",
            "subs x7, x7, #1",
        )
        self.assertTrue(all(i - 1 in p[i] for i in range(1, len(p))))
        p = graph(
            "fmov d<a>, x0",
            "umov x3, v<a>.d[0]",
            "ins v<a>.d[1], x1",
            "udot v<a>.4s, v1.16b, v2.4b[0]",
            "str q<a>, [sp]",
        )
        self.assertTrue({0, 1} <= p[2])
        self.assertIn(2, p[3])
        self.assertIn(3, p[4])

    def test_literal_and_all_table_operands(self):
        text = (
            START + "    ldr q<a>, .Lpick\n    ldr q<b>, [x1]\n"
            "    tbl v<x>.16b, {v<a>.16b, v<b>.16b}, v1.16b\n"
            + END
            + ".section .rodata\n.Lpick:\n    .word 1, 2, 3, 4\n"
        )
        _, zones = preprocess(text)
        self.assertEqual(zones[0].order[-1], 2)
        for invalid in (text.replace(".rodata", ".data"), text.replace(", 4", "")):
            with self.assertRaises(ValueError):
                preprocess(invalid)

    def test_memory_and_tags(self):
        p = graph(
            "str x1, [x0]",
            "str x2, [x0, #7]",
            "ldr w3, [x0, #5]",
            "str q2, [x0, #16]",
            "ldr x3, [x2, #64]",
        )
        self.assertTrue({0, 1} <= p[2])
        self.assertFalse(p[3])
        self.assertTrue({0, 1, 3} <= p[4])
        p = graph(
            "str x1, [sp] // @slothy:writes=[slot]", "ldr x3, [sp, #48] // @slothy:reads=[slot]"
        )
        self.assertIn(0, p[1])
        text = (
            "// @tags: scatter-output\n" + START + "    ldp x3, x4, [x0, #16]\n"
            "    str x4, [x0, #24]\n" + END
        )
        out, _ = preprocess(text)
        self.assertIn("@slothy:reads=[out_word_2,out_word_3]", out)
        self.assertIn("@slothy:writes=[out_word_3]", out)
        with self.assertRaises(ValueError):
            preprocess(text.replace("#24", "#23"))

    def test_replay_rejects_corruption(self):
        for a, b in [
            ("cmp x0, #1", "cset x3, cs"),
            ("str x1, [x0]", "ldr x3, [x2]"),
            ("str x1, [sp]", "str x2, [sp, #7]"),
            ("str q1, [x0]", "ldr w2, [x0, #13]"),
        ]:
            before = [decode(a), decode(b)]
            with self.assertRaises(ValueError):
                audit(before, before[::-1], [1, 0])
        with self.assertRaises(ValueError):
            audit(before, [before[0], decode("ldr w2, [x0, #14]")], [0, 1])

    def test_macros_and_names_across_zones(self):
        text = (
            ".macro LOAD dst, ptr\n    ldr \\dst, [\\ptr]\n.endm\n"
            + START
            + "    LOAD x<t>, x1\n    add x<t>, x<t>, #1\n"
            + END
            + "slothy_zone3_begin:\n    mul x4, x<t_dag0>, x<t>\nslothy_zone3_end:\n"
        )
        out, zones = preprocess(text, Options(iterations=101))
        self.assertEqual([z.number for z in zones], [8, 3])
        self.assertEqual(sum(z.iterations for z in zones), 101)
        self.assertIn("ldr x<t_dag0_>, [x1]", out)
        self.assertIn("add x<t>, x<t_dag0_>, #1", out)

    def test_unsupported_blocks_fail_closed(self):
        for s in [
            "b.ne .Lloop",
            "bl mul",
            ".inst 1",
            "ret",
            "ldr w1, [x2], #8",
            "ldr x3, [x1, x4]",
            "str q0, [x1, #64]!",
            "badop x1, x2",
            "add x3, x4, x5 // @slothy:locked",
            "ldr x1, [x2] ; ret",
            "mov v0.d[1], x1",
            "mov x1, #0\n// @slothy:reads=foo",
        ]:
            with self.subTest(line=s), self.assertRaises(ValueError):
                reorder_block(s)
        for s in [CHAINS, SOURCE + SOURCE, SOURCE.replace("8_end", "3_end"), START + END]:
            with self.assertRaises(ValueError):
                preprocess(s)


class CommandLineTests(unittest.TestCase):
    def test_isolated_cli_and_no_overwrite(self):
        with TemporaryDirectory() as work:
            root = Path(work)
            src, dst = root / "original.s", root / "trial.s"
            src.write_text(SOURCE)
            program = Path(__file__).resolve().parents[1]

            def call(*args, code=0):
                child = subprocess.run(
                    [sys.executable, "-B", "-S", program, src, *args],
                    cwd=root,
                    capture_output=True,
                    text=True,
                )
                self.assertEqual(child.returncode, code, child.stderr)
                return child.stdout

            self.assertEqual(call(), preprocess(SOURCE)[0])
            flags = ["--latency", "--contention", "--ooo", "--rob", "140"]
            call("-o", dst, *flags)
            call("--verify", dst, *flags)
            call("--verify", dst, code=1)
            call("-o", src, code=1)
            call("-o", dst, code=1)
            self.assertEqual(src.read_text(), SOURCE)
            self.assertIn("latency=1 contention=1 ooo=1 rob=140", dst.read_text())


if __name__ == "__main__":
    unittest.main()
