"""Order opaque operations using an unweighted dependency DAG and liveness.

The caller supplies every required ordering edge, including memory hazards and
tied-update chains. Values are storage lifetimes, so a tied update reads its
accumulator without starting a new lifetime. Exclude permanently reserved
registers from both the budgets and the lifetime maps.
"""

from collections import Counter, defaultdict
from dataclasses import dataclass
from graphlib import TopologicalSorter
from math import exp, inf
from random import Random


PRESETS = {
    "gq1": (1.00, 1.0, 0.2, 1),
    "gq2": (0.60, 0.7, 0.7, 1),
    "gq3": (1.25, 0.7, 0.6, 1),
    "gq4": (0.85, 0.7, 0.8, 2),
    "gq5": (1.50, 0.7, 0.6, 1),
    "gq6": (0.40, 1.0, 0.2, 1),
}


@dataclass(frozen=True)
class Options:
    """A file-wide search budget and independent, opt-in scoring features."""

    preset: str = "gq1"
    seed: int = 12
    iterations: int = 512
    latency: bool = False
    contention: bool = False
    ooo: bool = False
    rob: int | None = None

    def __post_init__(self):
        if self.preset not in PRESETS:
            raise ValueError(f"Unknown greedy preset {self.preset!r}")
        if type(self.seed) is not int:
            raise ValueError("Expected an integer seed")
        if type(self.iterations) is not int or self.iterations < 0:
            raise ValueError("Iterations must be a nonnegative integer")
        if not all(type(v) is bool for v in (self.latency, self.contention, self.ooo)):
            raise ValueError("Expected boolean model switches")
        if self.rob is not None and (type(self.rob) is not int or self.rob < 1):
            raise ValueError("ROB capacity must be a positive integer")

    @property
    def modeled(self):
        return self.latency or self.contention or self.ooo or self.rob is not None


class PressureError(ValueError):
    """A greedy prefix reached a dead end under the requested budgets."""


class DependencyOrder:
    def __init__(self, parents, reads, definitions, banks, limits, *, live_out=()):
        self.parents = {node: tuple(dict.fromkeys(pred)) for node, pred in parents.items()}
        self.users = {node: set() for node in parents}
        for node, pred in self.parents.items():
            for p in pred:
                if p not in self.users:
                    raise ValueError(f"Undeclared predecessor {p!r}")
                self.users[p].add(node)
        self.topo = tuple(TopologicalSorter(self.parents).static_order())
        if not self.topo:
            raise ValueError("An ordering needs at least one operation")
        self.reads = {i: frozenset(reads[i]) for i in self.topo}
        self.defs = {i: tuple(definitions[i]) for i in self.topo}
        self.banks, self.limits = dict(banks), dict(limits)
        if not self.limits or any(n < 0 for n in self.limits.values()):
            raise ValueError("Invalid register budget")
        self.uses = Counter(v for group in self.reads.values() for v in group)
        self.uses.update(live_out)
        defs = [v for group in self.defs.values() for v in group]
        if len(defs) != len(set(defs)):
            raise ValueError("A lifetime has multiple definitions")
        if set(self.uses) | set(defs) != set(banks) or set(banks.values()) - set(limits):
            raise ValueError("Every value needs one declared register bank")
        self.free = self.limits.copy()
        self.inputs = set(self.uses) - set(defs)
        for v in self.inputs:
            self.free[banks[v]] -= 1
        if min(self.free.values()) < 0:
            raise ValueError("Input pressure exceeds the budget")

        self.head, self.tail = {}, {}
        for i in self.topo:
            self.head[i] = max((self.head[p] + 1 for p in self.parents[i]), default=0)
        for i in reversed(self.topo):
            self.tail[i] = max((self.tail[j] + 1 for j in self.users[i]), default=0)
        self.length = max(self.head.values())
        self.critical = {i for i in self.topo if self.head[i] + self.tail[i] == self.length}
        self.join = {}
        for i in reversed(self.topo):
            self.join[i] = (
                self.head[i]
                if i in self.critical
                else min((self.join[j] for j in self.users[i]), default=inf)
            )

    def schedule(self, weight=1.0, delay=1.0, jitter=0.2, bucket=1, seed=12):
        """Mix branches near their join levels, subject to the live budgets."""
        if bucket <= 0 or jitter < 0:
            raise ValueError("Invalid level grouping or jitter")
        target = {}
        for i in self.topo:
            j = self.join[i]
            if j == inf:
                target[i] = max((target[p] for p in self.parents[i]), default=0) + delay
            else:
                target[i] = j - weight * (j - (self.length - self.tail[i]))
        rng = Random(seed)
        rank = {
            i: (int(target[i] // bucket) + rng.uniform(-jitter, jitter), rng.random(), k)
            for k, i in enumerate(self.parents)
        }
        free, left = self.free.copy(), self.uses.copy()
        live = set(self.inputs)
        todo = TopologicalSorter(self.parents)
        todo.prepare()
        ready, result = set(), []
        while todo.is_active():
            ready.update(todo.get_ready())
            for i in sorted(ready, key=rank.get):
                if not self.reads[i] <= live:
                    raise ValueError(f"Missing operand dependency at {i!r}")
                after = free.copy()
                dying = {v for v in self.reads[i] if left[v] == 1}
                for v in dying:
                    after[self.banks[v]] += 1
                for v in self.defs[i]:
                    after[self.banks[v]] -= 1
                if min(after.values()) >= 0:
                    break
            else:
                raise PressureError(f"Greedy order exceeds pressure after {len(result)} operations")
            left.subtract(self.reads[i])
            live.difference_update(dying)
            free = after
            for v in self.defs[i]:
                if left[v]:
                    live.add(v)
                else:
                    free[self.banks[v]] += 1
            ready.remove(i)
            todo.done(i)
            result.append(i)
        return result


def intervals(order, reads, defs, banks, protect=None):
    """Measure peak pressure. Optionally guard reuse of the original slots.

    Each subsequent definition using a slot must follow its former definition
    and all of its uses, except a final read by that definition itself. These
    extra edges yield a feasible fallback when a greedy prefix runs out of
    registers. No physical register assignment is emitted.
    """
    users = defaultdict(set)
    for i, values in reads.items():
        for v in values:
            users[v].add(i)
    left = Counter({v: len(s) for v, s in users.items()})
    busy = Counter(bank for (i, _), bank in banks.items() if i < 0)
    peak = {"x": busy["x"], "v": busy["v"]}
    spare = {"x": [], "v": []}

    def release(v):
        busy[banks[v]] -= 1
        spare[banks[v]].append(v)

    for i in order:
        for v in sorted(reads[i]):
            left[v] -= 1
            if not left[v]:
                release(v)
        for v in defs[i]:
            bank = banks[v]
            busy[bank] += 1
            peak[bank] = max(peak[bank], busy[bank])
            if spare[bank]:
                old = spare[bank].pop()
                if protect is not None:
                    protect[i].update(users[old] - {i})
                    if old[0] >= 0:
                        protect[i].add(old[0])
        for v in defs[i]:
            if not left[v]:
                release(v)
    return peak


def move(order, src, dst, parents, users):
    """Advance a node with its predecessors or delay it with its consumers.

    Both partitions keep their relative order. Only dependencies inside
    the crossed interval can be affected by the move.
    """
    if src == dst:
        return None
    forward = src < dst
    links = users if forward else parents
    marked = {order[src]}
    for k in range(src, dst, 1 if forward else -1):
        if order[k] in marked:
            marked.update(links[order[k]])
    lo, hi = min(src, dst), max(src, dst) + 1
    block = order[lo:hi]
    other = [i for i in block if i not in marked]
    if not other:
        return None
    group = [i for i in block if i in marked]
    return order[:lo] + (other + group if forward else group + other) + order[hi:]


def pressure_check(graph):
    """Pack symbolic lifetimes once for the annealing loop."""
    index = {v: k for k, v in enumerate(graph.banks)}
    uses = [graph.uses[v] for v in index]
    bank = [int(b == "v") for b in graph.banks.values()]
    reads = [[index[v] for v in graph.reads[i]] for i in range(len(graph.parents))]
    defs = [[index[v] for v in graph.defs[i]] for i in range(len(graph.parents))]
    initial = [graph.free["x"], graph.free["v"]]

    def fits(order):
        left, free = uses.copy(), initial.copy()
        for i in order:
            for v in reads[i]:
                left[v] -= 1
                if left[v] == 0:
                    free[bank[v]] += 1
            for v in defs[i]:
                free[bank[v]] -= 1
                if free[bank[v]] < 0:
                    return False
            for v in defs[i]:
                if not left[v]:
                    free[bank[v]] += 1
        return True

    return fits


def anneal(graph, data, start, options, extra=None):
    """Minimize proximity of dependent instructions with a fixed proposal budget."""
    n = len(start)
    rng = Random(options.seed)
    # Count only producer-to-consumer edges. Anti-dependencies constrain
    # legality but separating a read from an overwrite earns no bonus.
    edges = [(p, i) for i, preds in data.items() for p in sorted(preds)]
    proximity = [0.0] + [1.0 / k for k in range(1, n)]
    fits = pressure_check(graph)

    def score(order):
        pos = [0] * n
        for k, i in enumerate(order):
            pos[i] = k
        # Preserve the original left-to-right rounding across Python versions.
        # A different tie can change whether the acceptance test draws from rng.
        cost = 0.0
        for p, i in edges:
            cost += proximity[pos[i] - pos[p]]
        return cost if extra is None else cost + extra(order)

    current = best = start
    current_cost = best_cost = score(start)
    original = list(range(n))
    original_cost = score(original)
    if original_cost < best_cost:
        best, best_cost = original, original_cost

    steps = options.iterations
    for k in range(steps):
        t = k / steps
        if k in (3 * steps // 4, 9 * steps // 10):
            current, current_cost = best, best_cost
        src = rng.randrange(n)
        span = rng.choice((5, 5, 26, 26, 85, 85, max(1, n // 3), n))
        dst = src + rng.choice((-1, 1)) * rng.randint(1, span)
        trial = move(current, src, max(0, min(n - 1, dst)), graph.parents, graph.users)
        if trial is None or not fits(trial):
            continue
        cost = score(trial)
        if cost < best_cost:
            best, best_cost = trial, cost
        if t < 0.75:
            heat = 4 * exp(-4.9 * t)
        elif t < 0.9:
            heat = 1.6 * exp(-18 * (t - 0.75))
        else:
            heat = 0.46 * exp(-18 * (t - 0.9))
        if cost <= current_cost or rng.random() < exp((current_cost - cost) / heat):
            current, current_cost = trial, cost
    return best


def schedule(parents, reads, defs, banks, data, options, extra=None):
    """Return a validated order and peak counts for both symbol banks."""
    original = range(len(parents))
    peak = intervals(original, reads, defs, banks)
    graph = DependencyOrder(parents, reads, defs, banks, peak)
    guarded = False
    try:
        order = graph.schedule(*PRESETS[options.preset], seed=options.seed)
    except PressureError:
        # A greedy prefix can strand the suffix. Guard reuse of the input
        # lifetime slots only for constructing a feasible starting order.
        guarded = True
        constrained = {i: set(pred) for i, pred in parents.items()}
        intervals(original, reads, defs, banks, protect=constrained)
        fallback = DependencyOrder(constrained, reads, defs, banks, peak)
        order = fallback.schedule(*PRESETS[options.preset], seed=options.seed)

    if options.iterations and len(order) > 1:
        order = anneal(graph, data, order, options, extra)
    seen = set()
    for i in order:
        if i in seen or not parents[i] <= seen:
            raise ValueError(f"Invalid dependency order at instruction {i}")
        seen.add(i)
    if len(seen) != len(parents):
        raise ValueError("Incomplete order")
    now = intervals(order, reads, defs, banks)
    if any(now[b] > peak[b] for b in peak):
        raise ValueError("Ordering exceeded the input's symbolic pressure")
    return order, guarded, peak, now
