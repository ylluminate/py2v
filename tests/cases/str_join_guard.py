from math import *


class Worker:
    def __init__(self, name: str) -> None:
        self.name = name

    def join(self) -> str:
        return "joined " + self.name


class Pair:
    def __init__(self, sep: str) -> None:
        self.sep = sep

    def join(self, a: str, b: str) -> str:
        return a + self.sep + b


def combine(flag: bool) -> str:
    return ("-" if flag else "+").join(["a", "b"])


def main() -> None:
    print(",".join(["a", "b"]))
    sep = "-"
    parts = ["x", "y", "z"]
    print(sep.join(parts))
    print(combine(True))
    print(combine(False))
    print(" , ".strip().join(["a", "b"]))
    print(f"{sep}".join(parts))
    print(str(12).join(["a", "b"]))
    w = Worker("w1")
    print(w.join())
    p = Pair("+")
    print(p.join("left", "right"))
    print(floor(2.5))


if __name__ == "__main__":
    main()
