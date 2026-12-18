# set.add and set.discard edit the deduplicated array V holds for a set in place: adding an
# item already there and discarding one that is missing change nothing and raise nothing.
# A class with its own add and discard methods keeps its method calls.


class Tagged:
    def __init__(self) -> None:
        self.tags: set[str] = {"base"}

    def tag(self, name: str) -> None:
        self.tags.add(name)

    def untag(self, name: str) -> None:
        self.tags.discard(name)


class Bag:
    def __init__(self) -> None:
        self.items: list[int] = []

    def add(self, x: int) -> None:
        self.items.append(x)

    def discard(self, x: int) -> None:
        if x in self.items:
            self.items.remove(x)


def mark(seen: set[int], v: int) -> None:
    seen.add(v)


def add_external_tag(target: Tagged, name: str) -> None:
    target.tags.add(name)


def main() -> None:
    s = {1, 2}
    s.add(3)
    s.add(2)
    print(len(s), 3 in s, 2 in s, sum(s))
    s.discard(1)
    s.discard(99)
    print(len(s), 1 in s, 2 in s, 99 in s)
    seen = {0}
    mark(seen, 5)
    mark(seen, 5)
    mark(seen, 7)
    print(len(seen), 5 in seen, 7 in seen, sum(seen))
    words = {"a"}
    words.add("b")
    words.add("a")
    words.discard("a")
    words.discard("zz")
    print(len(words), "a" in words, "b" in words, "zz" in words)
    t = Tagged()
    t.tag("x")
    t.tag("y")
    t.tag("x")
    t.untag("y")
    t.untag("q")
    add_external_tag(t, "ext")
    t.tags.add("direct")
    print(len(t.tags), "x" in t.tags, "y" in t.tags, "base" in t.tags, "ext" in t.tags, "direct" in t.tags)
    t2 = Tagged()
    add_external_tag(t2, "only")
    print(len(t2.tags), "only" in t2.tags)
    b = Bag()
    b.add(4)
    b.add(4)
    b.discard(4)
    b.discard(9)
    print(b.items)


main()
