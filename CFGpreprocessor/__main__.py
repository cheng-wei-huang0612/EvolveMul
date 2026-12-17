"""Preorder symbolic assembly before register allocation or window scheduling."""

import argparse
from pathlib import Path
import sys

if not __package__:  # Also accept python3 /path/to/CFGpreprocessor/
    sys.path.insert(0, str(Path(__file__).resolve().parents[1]))

from CFGpreprocessor import Options, preprocess, reorder_block
from CFGpreprocessor.order import PRESETS


def main(argv=None):
    parser = argparse.ArgumentParser(
        prog="CFGpreprocessor", description=__doc__, allow_abbrev=False
    )
    parser.add_argument("source", nargs="+", type=Path, help="input .sym.s file")
    target = parser.add_mutually_exclusive_group()
    target.add_argument("-o", "--output", type=Path, help="create a new file (default stdout)")
    target.add_argument("--check", action="store_true", help="audit one or more inputs in memory")
    target.add_argument(
        "--verify", type=Path, help="require a byte-identical result with these options"
    )
    parser.add_argument(
        "--block", action="store_true", help="accept a single unmarked straight-line body"
    )
    parser.add_argument(
        "--preset", choices=PRESETS, default="gq1", help="greedy preset (default gq1)"
    )
    parser.add_argument("--seed", type=int, default=12, help="random seed (default 12)")
    parser.add_argument(
        "--iterations",
        type=int,
        default=512,
        help="annealing proposals per file (default 512, 0 for greedy only)",
    )
    model = parser.add_argument_group("optional scoring assumptions (all off by default)")
    model.add_argument(
        "--latency",
        "--instruction-latency",
        action="store_true",
        help="use instruction-dependent delays",
    )
    model.add_argument(
        "--contention",
        "--execution-unit-contention",
        action="store_true",
        help="reserve shared execution units",
    )
    model.add_argument(
        "--ooo",
        "--out-of-order",
        action="store_true",
        help="let independent instructions issue out of order",
    )
    model.add_argument(
        "--rob",
        "--reorder-buffer",
        type=int,
        metavar="N",
        help="bound the reorder buffer to N instructions",
    )
    args = parser.parse_args(argv)
    if len(args.source) > 1 and not args.check:
        parser.error("multiple inputs require --check")
    try:
        options = Options(
            preset=args.preset,
            seed=args.seed,
            iterations=args.iterations,
            latency=args.latency,
            contention=args.contention,
            ooo=args.ooo,
            rob=args.rob,
        )
    except ValueError as exc:
        parser.error(str(exc))

    zones = moved = nodes = 0
    for src in args.source:
        try:
            text = src.read_bytes().decode()
            if args.block:
                result, zone = reorder_block(text, options)
                reports = [zone]
            else:
                result, reports = preprocess(text, options)
            zones += len(reports)
            moved += sum(z.moved for z in reports)
            nodes += sum(len(z.order) for z in reports)
            if args.verify:
                if args.verify.read_bytes() != result.encode():
                    raise ValueError(f"result differs from {args.verify}")
            elif args.output:
                with args.output.open("xb") as f:
                    f.write(result.encode())
            elif not args.check:
                sys.stdout.buffer.write(result.encode())
        except (ValueError, OSError) as exc:
            parser.exit(1, f"{src}: {exc}\n")
    if args.check or args.verify:
        print(f"files={len(args.source)} zones={zones} instructions={nodes} moved={moved}")


if __name__ == "__main__":
    main()
