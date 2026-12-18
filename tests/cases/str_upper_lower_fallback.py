# A star import leaves `str.upper`/`str.lower` to the backend's fallback, which rewrites only a
# proven string; a class defining its own `upper`/`lower` keeps its methods and arguments.
from math import *
from typing import Optional


class Shout:
    def __init__(self, word: str) -> None:
        self.word = word

    def upper(self) -> str:
        return self.word + "!"

    def lower(self, k: int) -> str:
        return self.word[:k]


class Repeat:
    def __init__(self, word: str) -> None:
        self.word = word

    def upper(self, n: int) -> str:
        return self.word * n


def cases(s: str) -> str:
    return "[" + s.upper() + "|" + s.lower() + "]"


def label(n: int) -> str:
    return (f"x{n}" if n > 0 else "yo").upper()


def loud(text: Optional[str], flag: bool) -> str:
    if text is None:
        return "none"
    first = (f"{text}!" if flag else text).upper()
    return first + (text if flag else "Y").lower()


def main() -> None:
    print(label(0), label(1))
    print([loud("Ab", True), loud("Ab", False), loud(None, True)])
    for text in ["Hello, World", "", "abc123!?-_", "MiXeD cAsE", "café ÉCOLE"]:
        print(cases(text))
    print(floor(2.5))
    shout = Shout("hey")
    print(shout.upper())
    print(shout.lower(2))
    print(Repeat("ab").upper(3))


main()
