"""Optional issue-time heuristic for comparing already legal permutations.

A small A76-inspired model, adapted from the multiplication experiments.
Only the annealing score uses this module. No instruction order, binding,
or hard scheduling constraint is produced here.
"""

import re

from .aarch64 import TIED


def _kind(ins):
    name = ins.op
    if name.startswith("ld"):
        return "load"
    if ins.store:
        return "store"
    if name in ("umov", "smov", "fmov"):
        return "transfer"
    if name.startswith(
        (
            "umul",
            "uml",
            "umad",
            "umsu",
            "smul",
            "sml",
            "smad",
            "smsu",
            "mul",
            "madd",
            "msub",
            "mneg",
        )
    ):
        return "vmul" if ins.regs[0].startswith("v") else "imul"
    if name == "extr" or (
        name in ("add", "adds", "sub", "subs")
        and re.search(r"(?:ls[lr]|asr) #(?:[4-9]|\d{2})\b", ins.line.partition("//")[0])
    ):
        return "imul"
    if ins.regs[0].startswith("v"):
        if name.startswith(("shl", "ush", "ssh", "ursh", "srsh")):
            return "shift"
        return "vector"
    return "integer"


def _gap(src, dst, before, after):
    if before == "store" and after == "load":
        return 4
    if before == after == "vmul" and dst.op in TIED and dst.regs[0] == src.regs[0]:
        return 1
    if before == after == "imul" and dst.op.endswith("l") and dst.regs[-1] == src.regs[0]:
        return 1
    if before == "vector" and src.op in ("tbl", "ssra", "usra", "srsra"):
        return 3
    return _LATENCY[before]


_LATENCY = {
    "integer": 1,
    "imul": 2,
    "transfer": 4,
    "vector": 2,
    "vmul": 4,
    "shift": 2,
    "load": 4,
    "store": 1,
}

# Each tuple is a set of alternatives. A mask can require multiple ports.
_X0, _X1, _V0, _V1, _L0, _L1, _S = (1 << i for i in range(7))
_SLOTS = {
    "integer": (_X1, _X0),
    "imul": (_X0,),
    "transfer": (_V0 | _X0,),
    "vector": (_V1, _V0),
    "vmul": (_V0,),
    "shift": (_V1,),
    "load": (_L0, _L1),
    "store": (_S,),
}


class IssueModel:
    def __init__(self, ops, data, options):
        self.options = options
        # OoO and ROB can be used on a unit-cost graph with no opcode table.
        kinds = list(map(_kind, ops)) if options.latency or options.contention else None
        self.needs, self.duration, self.ports = [], [], []
        for i, ins in enumerate(ops):
            self.needs.append(
                [
                    (p, _gap(ops[p], ins, kinds[p], kinds[i]) if options.latency else 1)
                    for p in sorted(data[i])
                ]
            )
            self.duration.append(_LATENCY[kinds[i]] if options.latency else 1)
            if options.contention:
                pair = ins.width > 16 or (ins.op == "ldp" and ins.width > 8)
                self.ports.append((_L0 | _L1,) if pair and kinds[i] == "load" else _SLOTS[kinds[i]])

    def __call__(self, order):
        """Score a four-wide stream with independently selectable constraints."""
        issued, retired = [0] * len(order), []
        busy = {}
        last = completed = waiting = worst = 0
        capacity = self.options.rob
        for j, i in enumerate(order):
            enter = j // 4
            if capacity is not None and j >= capacity:
                enter = max(enter, retired[j - capacity])
            clock = enter if self.options.ooo else max(enter, last)
            for p, delay in self.needs[i]:
                clock = max(clock, issued[p] + delay)
            if self.options.contention:
                while True:
                    used = busy.get(clock, 0)
                    for mask in self.ports[i]:
                        if not used & mask:
                            busy[clock] = used | mask
                            break
                    else:
                        clock += 1
                        continue
                    break
            issued[i] = clock
            completed = max(completed, clock + self.duration[i])
            if capacity is not None:
                retired.append(completed)
            last = max(last, clock)
            waiting += clock - enter
            worst = max(worst, clock - enter)
        return 1.1 * completed + 0.42 * last + 0.25 * worst + 0.002 * waiting
