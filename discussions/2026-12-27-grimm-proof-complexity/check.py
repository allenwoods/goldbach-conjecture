"""Small finite checks for §§1–5, 8 and 10. Python 3.10+, standard library."""

from collections import Counter
from itertools import product
from math import lcm, prod


def matching(rows):
    """Maximum cardinality via augmenting paths, allowing empty rows."""
    owner = {}

    def augment(i, visited):
        for y in rows[i]:
            if y in visited:
                continue
            visited.add(y)
            if y not in owner or augment(owner[y], visited):
                owner[y] = i
                return True
        return False

    for i in range(len(rows)):
        augment(i, set())
    return len(owner)


def deficiency(rows):
    """Independent Hall calculation by enumerating subsets of inputs."""
    best = 0
    for mask in range(1 << len(rows)):
        labels = set()
        for i, row in enumerate(rows):
            if mask >> i & 1:
                labels.update(row)
        best = max(best, mask.bit_count() - len(labels))
    return best


def exp_cost(f):
    # Exactly 2**(k H(X|f(X))) for uniform X. Avoid floating-point logs.
    return prod(m**m for m in Counter(f).values())


def graphs(k, m):
    options = [tuple(i for i in range(m) if mask >> i & 1)
               for mask in range(1 << m)]
    return product(options, repeat=k)


def check_relations():
    count = total = 0
    for k in range(1, 5):
        for m in range(1, 4):
            for rows in graphs(k, m):
                count += 1
                d = k - matching(rows)
                assert d == deficiency(rows)
                # An erasure (-1) never counts. Best decoding recovers one
                # input per distinct label among the remaining outputs.
                best = max(len(set(f) - {-1})
                           for f in product(*(r or (-1,) for r in rows)))
                assert best == k - d
                if not all(rows):
                    continue  # no everywhere-legal encoder
                total += 1
                cost = min(exp_cost(f) for f in product(*rows))
                assert 4**d <= cost <= (d + 1)**(d + 1)
                assert (cost == 1) == (d == 0)
                if d == 1:
                    assert cost == 4
    print(f"Hall deficiency and decoding: {count} graphs")
    print(f"Entropy bounds (integer arithmetic): {total} left-total graphs")


def check_transfer():
    # All 3x3 graphs, all relabelings, all subsets of erased rows.
    defects = {g: 3 - matching(g) for g in graphs(3, 3)}
    cases = tight = 0
    for graph, d in defects.items():
        for h in product(range(3), repeat=3):
            t = 3 - len(set(h))
            image = tuple(tuple(sorted({h[y] for y in row})) for row in graph)
            for mask in range(8):
                new = tuple(() if mask >> i & 1 else row
                            for i, row in enumerate(image))
                bound = d + mask.bit_count() + t
                assert defects[new] <= bound
                cases += 1
                tight += defects[new] == bound
    print(f"Relabeling and erasure: {cases} cases, {tight} tight")


def check_grimm(limit=10_000):
    factors = [[] for _ in range(limit + 1)]
    for p in range(2, limit + 1):
        if not factors[p]:
            for n in range(p, limit + 1, p):
                factors[n].append(p)
    rows = factors[24:29]
    options = list(product(*rows))
    assert len(options) == 8
    assert (3, 5, 13, 3, 7) in options
    assert exp_cost((3, 5, 13, 3, 7)) == 4
    assert [f for f in options if len(set(f)) == 5] == [(2, 5, 13, 3, 7)]
    print("24..28: 8 legal assignments, 1 injective, H(first) = 2/5 bit")
    primes = [p for p in range(2, limit + 1) if factors[p] == [p]]
    gaps = easy = 0
    for p, q in zip(primes, primes[1:]):
        k = q - p - 1
        if not k:
            continue
        gaps += 1
        assert matching(factors[p + 1:q]) == k
        if k < 2 or p + 1 <= lcm(*range(1, k)):
            continue
        labels = set()
        for n in range(p + 1, q):
            for r in factors[n]:
                power = r
                while n % (power * r) == 0:
                    power *= r
                if power >= k:
                    assert r not in labels
                    labels.add(r)
                    break
        assert len(labels) == k
        easy += 1
    print(f"Nonempty prime gaps with endpoints <= {limit}: {gaps} matched")
    print(f"LCM criterion (k >= 2): {easy} checked by explicit labels")


def check_coverage(limit=128):
    """Test bounded traces, not the undecidable halting problem."""
    cases = 0
    # A trace emits a halt at step t, or never during the experiment.
    for t in [None, *range(limit)]:
        selected = []
        for n in range(1, 2 * limit + 1):
            shift = False
            # Decide membership with a bounded simulation only.
            for step in range(n + 1):
                if step == t:
                    shift = step + 2 <= n < 2 * (step + 2)
                    break
            selected.append(2 * n + int(shift))
        assert all(1 <= b - a <= 3 for a, b in zip(selected, selected[1:]))
        # All pairs, including diagonal pairs. No omitted larger member can
        # contribute to a target <= 4*limit because all members are positive.
        sums = {x + y for x in selected for y in selected}
        missing = set()
        for N in range(1, limit + 1):
            missing.update(m for m in (4 * N - 2, 4 * N) if m >= 4 and m not in sums)
            h = None if t is None else t + 2
            expected = {4*h - 2, 4*h} if h is not None and h <= N else set()
            assert missing == expected
            if not missing:
                for r in range(2, 2*N + 1):
                    a, b = selected[r//2 - 1], selected[(r+1)//2 - 1]
                    assert a + b == 2*r
            cases += 1
    print(f"Traces and cutoffs: {cases} exact missing sets and coverage tests")
    print("All finite checks passed.")


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run without -O to keep the assertions active.")
    check_grimm()
    check_relations()
    check_transfer()
    check_coverage()
