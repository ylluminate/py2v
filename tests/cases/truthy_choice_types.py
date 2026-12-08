def pick(name: str, items: list[int], n: int, f: float, m: dict[str, int]) -> None:
    print(name or 'default')
    print(items or [7])
    print(n or 5)
    print(f or 2.5)
    print(m or {'z': 1})
    print(name and 'has')
    print(n and 9)
    print(items and [1, 2])
    print(f and 0.5)
    if not items:
        print('no items')
    if not name:
        print('no name')
    if not m:
        print('no map')
    if n:
        print('n')
    if not f:
        print('no f')


def fallback(items: list[int], names: dict[str, str]) -> None:
    print(items or [])
    print(names or {})


def make_list(n: int) -> list[int]:
    return [1] * n


def make_map(n: int) -> dict[str, int]:
    table: dict[str, int] = {}
    if n:
        table['k'] = 1
    return table


def make_float(n: int) -> float:
    return n / 2


def make_int(n: int) -> int:
    return n * 2


def make_str(n: int) -> str:
    return 'ab' * n


def computed() -> None:
    spare_map: dict[str, int] = {'none': 0}
    for n in [0, 1]:
        print(make_list(n) or [9])
        print(make_map(n) or spare_map)
        print(make_float(n) or 7.5)
        print(make_int(n) or 3)
        print(make_str(n) or 'empty')
        print(make_str(n) and 'full')
        print(make_int(n) and 4)
        print(make_list(n) and [5, 6])
    name = ''
    print(name or make_str(2))
    print(name and make_str(2))


def main() -> None:
    pick('', [], 0, 0.0, {'k': 0})
    pick('x', [1], 3, 1.5, {'a': 2})
    no_names: dict[str, str] = {}
    fallback([], no_names)
    fallback([4], {'a': 'b'})
    count = 3
    while count:
        count -= 1
    print(count)
    first = ''
    second = 'second'
    third = 'third'
    print(first or second or third)
    print(first or '' or third)
    print(second and third and first)
    print(second and third)
    computed()


main()
