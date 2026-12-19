def ensure(d: dict[str, int], k: str, v: int) -> int:
    return d.setdefault(k, v)


class Cache:
    def __init__(self) -> None:
        self.store: dict[str, int] = {}

    def remember(self, k: str, v: int) -> int:
        return self.store.setdefault(k, v)


class Registry:
    def __init__(self) -> None:
        self.calls = 0

    def setdefault(self, k: str, v: int) -> int:
        self.calls += 1
        return len(k) + v


class ListRegistry:
    def __init__(self) -> None:
        self.calls = 0

    def setdefault(self, k: str, values: list[int]) -> int:
        self.calls += 1
        return len(k) + len(values)


def main() -> None:
    counts: dict[str, int] = {"zero": 0}
    print(counts.setdefault("a", 5))
    print(counts.setdefault("a", 9))
    print(counts.setdefault("zero", 7))
    print(counts.get("a", -1), counts.get("zero", -1), len(counts))

    names: dict[int, str] = {1: ""}
    print("[" + names.setdefault(1, "one") + "]")
    print(names.setdefault(2, "two"))
    print(len(names), names.get(2, "?"))

    flags: dict[str, bool] = {"off": False}
    print(flags.setdefault("off", True))

    groups: dict[str, list[int]] = {}
    groups.setdefault("g", [1, 2])
    groups.setdefault("g", [3])
    print(groups.get("g", [0]))

    scores: dict[str, int] = {}
    print(ensure(scores, "x", 3))
    print(ensure(scores, "x", 4))
    print(scores.get("x", -1), len(scores))

    cache = Cache()
    print(cache.remember("k", 1))
    print(cache.remember("k", 2))
    print(len(cache.store))
    direct = Cache()
    print(direct.store.setdefault("x", 1), direct.store.setdefault("x", 9), len(direct.store))

    reg = Registry()
    print(reg.setdefault("abc", 1))
    print(reg.calls)
    lists = ListRegistry()
    print(lists.setdefault("abc", [1, 2]))
    print(lists.calls)


if __name__ == "__main__":
    main()
