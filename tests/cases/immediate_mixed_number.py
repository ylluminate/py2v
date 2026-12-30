from typing import Generic, TypeVar

T = TypeVar("T")


def mark(value: int) -> int:
    print("integer", value)
    return value


def fraction(value: float) -> float:
    print("float", value)
    return value


def local_ops(a: int, b: float) -> None:
    y = -max(b, a)
    print(-y, +y, y % 3, y // 3, y ** 2, 2 ** max(b, a))


def aug_ops(a: int, b: float) -> None:
    y = max(b, a)
    y += 1
    print(y)
    y %= 3
    print(y)
    y //= 2
    print(y)
    y **= 2
    print(y)


def rebind_from_number(a: int, b: float) -> None:
    y = max(b, a)
    print(y)
    y = 7
    print(y)
    y = 2.5
    print(y)


def twice(k: int) -> int:
    mod_x = k * 2
    return mod_x


def outer_capture(a: int, b: float) -> None:
    n = max(b, a)

    def inner():
        return -n

    print(n, inner())


def outer_shadow(a: int, b: float) -> None:
    n = max(b, a)

    def inner():
        n = 3
        return -n

    print(n, inner())


def outer_for_shadow(a: int, b: float) -> None:
    n = max(b, a)

    def inner() -> None:
        for i, n in enumerate([1, 2]):
            print(i, -n)

    print(n)
    inner()


def outer_nonlocal(a: int, b: float) -> None:
    n = -max(b, a)

    def inc() -> None:
        nonlocal n
        n += 1

    def reset() -> None:
        nonlocal n
        n = 7

    inc()
    print(n)
    reset()
    print(n)


def aug_side_effect_ops(a: int, b: float) -> None:
    x = 5.5

    def touch() -> float:
        nonlocal x
        x = 100.0
        print("touch")
        return b

    x %= max(a, touch())
    print(x)
    x = 5.5
    x //= max(a, touch())
    print(x)
    x = 5.5
    x += max(a, touch())
    print(x)

    def inner_mut() -> None:
        nonlocal x
        x = 5.5
        x %= max(a, touch())
        print(x)

    inner_mut()
    m = max(a, b)

    def touch_num() -> int:
        nonlocal m
        m = max(100, 100.0)
        return 1

    m += touch_num()
    print(m)


def aug_kind_only_side_effect() -> None:
    a: int = 5
    b: float = 5.0
    m = max(b, a)

    def touch_kind() -> int:
        nonlocal m
        print("touch", m)
        m = max(a, b)
        return 2

    m //= touch_kind()
    print(m)


class FloatMeter:
    total: float

    def __init__(self, total: float) -> None:
        self.total = total

    def bump(self, a: int, b: float) -> None:
        self.total += max(a, b)
        self.total %= max(2, 1.5)


def aug_float_targets(a: int, b: float) -> None:
    levels = [0.5, 1.5]
    levels[0] += max(a, b)
    print(levels)
    levels2 = [5.5, 5.5]
    levels2[0] //= max(0, 0.1)
    levels2[1] %= max(2, 1.5)
    print(levels2)
    samples = [1.5, 2.0]
    levels3 = [0.5]
    levels3[0] += sum([x for x in samples if x < 0.0])
    print(levels3)
    picked = 0

    def pick() -> int:
        nonlocal picked
        picked += 1
        return 0

    levels4 = [1.5, 2.5]
    levels4[pick()] += max(a, b)
    print(levels4, picked)
    meter = FloatMeter(5.5)
    meter.bump(a, b)
    meter.total += max(a, b)
    print(meter.total)


def tuple_unpack_ops(a: int, b: float) -> None:
    x, y = -max(b, a), -min(b, a)
    print(-x, -y)
    x, y = y, x
    print(-x, -y)
    [lx, ly] = [-max(b, a), -min(b, a)]
    print(-lx, -ly)
    tx, ty = [-max(b, a), -min(b, a)]
    print(-tx, -ty)
    [single] = [-max(b, a)]
    print(-single)


def closure_arith_ops(a: int, b: float) -> None:
    def inner():
        return -max(b, a)

    print(-inner(), inner() % 3, inner() // 2)


def outer_match_walrus_shadow(a: int, b: float) -> None:
    n = max(b, a)

    def inner_match(v: int) -> None:
        match v:
            case 0:
                print(0)
            case n:
                print(-n)

    def inner_walrus() -> None:
        if (n := 5) > 0:
            print(-n)

    def inner_walrus_ret() -> int:
        if (n := 5) > 0:
            return -n
        return 0

    def inner_comp_filter() -> None:
        print([v for v in [1, 2, 3] if (n := v) > 1])

    def inner_comp_elt() -> None:
        print([-(n := v) for v in [1, 2]])

    print(n, inner_walrus_ret())
    inner_match(5)
    inner_walrus()
    inner_comp_filter()
    inner_comp_elt()


class Crate(Generic[T]):
    count: int

    def __init__(self, seed: T) -> None:
        self.count = len(str(seed)) - len(str(seed))

    def box(self, v: T) -> int:
        return self.count + len(str(v))


def tuple_unpack_list_ops(a: int, b: float) -> None:
    xs, n = [max(a, b) for _ in range(2)], 3
    values, m = [0 if i == 0 else 8 / i for i in (0, 2)], 3
    x = y = -max(b, mark(a))
    u, v = p, q = max(a, b), min(a, b)
    [r, s] = [w, z] = [-max(b, mark(a)), -min(b, a)]
    na = max(1, 0.0)
    nb = max(3, 0.0)
    na, nb = nc, nd = max(na, mark(3)), min(nb, mark(1))
    ea = max(1, 0.0)
    eb = max(3, 0.0)
    ea, eb = eb, ea = max(ea, eb), min(eb, ea)
    ox, oy = op, ox = max(a, b), min(a, b)
    d = [0, 0]
    d[0], dx = dp, dq = 1, max(a, b)
    seed = max(a, b)
    crate = Crate(seed)
    crate.count, cx = cp, cq = 2, min(a, b)
    kb, kn = crate.box(max(a, b)), 3
    _, w1 = _, w2 = mark(1), max(a, b)
    sxs, sn = sys_, sm = ["ok"], max(a, b)
    nl = max(a, b)

    def nonlocal_chain() -> None:
        nonlocal nl
        nl, ny = np, nq = max(nl, a), min(nl, b)
        print(nl, ny, np, nq)

    nonlocal_chain()
    print(xs, n, "%d" % xs[1])
    print(values, m, -x, -y)
    print(u, v, p, q, -r, -s, -w, -z)
    print(na, nb, nc, nd, ea, eb, ox, oy, op)
    print(d, dx, dp, dq, crate.count, cx, cp, cq, kb, kn, w1, w2, nl, sxs[0], sn, sys_[0], sm)


def aug_kind_flip(a: int, b: float) -> None:
    x = max(a, b)
    x /= 2
    y = max(a, b)
    y += 0.5
    z = max(a, b)
    z **= -1
    nl = max(a, b)

    def flip_nl() -> None:
        nonlocal nl
        nl /= 2

    flip_nl()
    fl = 1.5
    fl += max(a, b)
    fl_fd = 5.5
    fl_fd //= max(0, 0.1)
    fl_mod = 5.5
    fl_mod %= max(2, 1.5)
    fl_div = 5.0
    fl_div /= max(a, b)
    fl_pow = 2.0
    fl_pow **= max(2, 1.5)
    xs = [max(a, b) for _ in range(2)]
    xs += [1]
    print(x, -x, y, z, nl, fl, fl_fd, fl_mod, fl_div, fl_pow, xs)


print(-max(0, -0.0), -min(-0.0, 0), -max(0.0, 0))
print(max(mark(3), fraction(2.25)) % min(mark(2), fraction(5.0)))
print(-min(fraction(4.5), mark(-6)))
print(+min(4, 4.0), -(-max(3.0, 3)))
print(min(-4, 1.5) % 3, max(-3.5, 1) // -3)
print(max(1, 4.5) % -2.5, min(-2.25, 1) // 1.5)
print(5 % max(2, 1.0), -5 // min(3.0, 8))
print(max(4.5, 2) // min(2, 3.0))
a: int = 4
b: float = 4.5
flag: bool = True
mod_x = max(1, 2.0)
print(mod_x, twice(5))
print("%.2f" % max(b, a), "%s %.2f" % ("ok", max(b, a)), "%.2f" % -max(b, a))
print("%d" % max(a, b), "%d" % max(b, a))
print("%d" % [max(a, b) for _ in range(2)][1], "%.2f" % [-max(a, b) for _ in range(2)][0])
local_ops(5, 4.5)
local_ops(4, 4.5)
aug_ops(2, 3.0)
aug_ops(4, 2.0)
aug_kind_flip(4, 2.5)
aug_kind_flip(4, 5.0)
aug_side_effect_ops(2, 1.5)
aug_side_effect_ops(2, 2.5)
aug_kind_only_side_effect()
aug_float_targets(5, 4.5)
aug_float_targets(2, 2.5)
rebind_from_number(2, 3.0)
rebind_from_number(3, 2.0)
outer_capture(3, 3.0)
outer_capture(3, 2.5)
outer_shadow(3, 3.0)
outer_shadow(3, 2.5)
outer_for_shadow(3, 3.0)
outer_nonlocal(3, 3.0)
outer_nonlocal(3, 2.5)
tuple_unpack_ops(4, 4.5)
tuple_unpack_ops(4, 4.0)
tuple_unpack_list_ops(5, 4.5)
tuple_unpack_list_ops(4, 4.5)
closure_arith_ops(4, 4.5)
closure_arith_ops(4, 4.0)
outer_match_walrus_shadow(3, 3.0)
print(-(max(b, a) if flag else 0.5), -(max(b, a) ** 2))
