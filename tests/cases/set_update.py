class Tagged:
    def __init__(self) -> None:
        self.tags: set[str] = {"red"}

    def tag(self, extra: set[str]) -> None:
        self.tags.update(extra)


class Meter:
    def __init__(self) -> None:
        self.total = 0

    def update(self, v: int) -> int:
        self.total += v
        return self.total


def merge(dst: set[int], src: set[int]) -> None:
    dst.update(src)


def members(values: set[int]) -> list[int]:
    return [v for v in range(12) if v in values]


def main() -> None:
    seen = {1, 2, 3}
    more = {3, 4, 5}
    seen.update(more)
    print(len(seen), members(seen))
    seen.update([5, 6, 6, 7])
    print(len(seen), members(seen))
    seen.update()
    print(len(seen), 7 in seen, 8 in seen)
    dst = {10, 2}
    merge(dst, {2, 11})
    print(len(dst), members(dst))
    t = Tagged()
    t.tag({"blue", "red"})
    t.tag({"green"})
    print(len(t.tags), [n for n in ["blue", "green", "red", "white"] if n in t.tags])
    m = Meter()
    print(m.update(4), m.update(6))


if __name__ == "__main__":
    main()
