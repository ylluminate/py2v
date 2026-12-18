class Bag:
    def __init__(self, items: list[int]) -> None:
        self.items = items

    def union(self, other: "Bag") -> "Bag":
        return Bag(self.items + other.items)


def show(values: set[int]) -> list[int]:
    return sorted(values)


def show_text(values: set[str]) -> list[str]:
    return sorted(values)


def tagged(label: str, values: set[int]) -> set[int]:
    print(label)
    return values


def main() -> None:
    a: set[int] = {1, 2, 3, 4}
    b: set[int] = {3, 4, 5, 6}
    empty: set[int] = a.difference(a)
    far: set[int] = {10, 20}
    print(show(a.union(b)))
    print(show(a.intersection(b)))
    print(show(a.difference(b)))
    print(show(b.difference(a)))
    print(show(a.symmetric_difference(b)))
    print(show(a.union([7, 8, 1])))
    print(show(a.intersection([4, 1, 9])))
    print(show(a.difference(empty)))
    print(show(empty.union(far)))
    print(show(empty.intersection(a)))
    print(show(a.symmetric_difference(a)))
    print(a.issubset(a), a.issuperset(a), a.isdisjoint(a))
    print(a.issubset(b), a.issuperset({1, 2}), a.isdisjoint(far))
    print(empty.issubset(a), empty.issuperset(a), empty.isdisjoint(empty))
    print({1, 2}.issubset(a), a.issubset([1, 2, 3, 4, 5]))
    print(show(a), show(b))
    print(tagged("left", a).issuperset(tagged("right", {1})))
    words: set[str] = {"red", "green", "blue"}
    warm: set[str] = {"red", "orange"}
    print(show_text(words.union(warm)))
    print(show_text(words.intersection(warm)))
    print(show_text(words.difference(warm)))
    print(show_text(words.symmetric_difference(warm)))
    print(words.issubset(warm), words.issuperset({"red"}), words.isdisjoint({"pink"}))
    print(show_text(words), show_text(warm))
    joined = Bag([1, 2]).union(Bag([2, 3]))
    print(joined.items)


main()
