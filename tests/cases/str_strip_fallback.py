from math import *
from typing import Optional


class Trimmer:
    def __init__(self, text: str) -> None:
        self.text = text

    def strip(self) -> str:
        return "<" + self.text + ">"

    def lstrip(self, n: int) -> str:
        return self.text[n:]

    def rstrip(self, a: int, b: int) -> str:
        return self.text[: len(self.text) - a - b]


def show(label: str, value: str) -> None:
    print(label + "=[" + value + "]")


def clean(n: int) -> str:
    return (f" {n} " if n > 0 else " yo ").strip()


def cut(text: Optional[str], flag: bool) -> str:
    if text is None:
        return "none"
    first = (f" {len(text)} " if flag else text).strip()
    return first + (text if flag else " y ").rstrip()


def main() -> None:
    print(clean(1), clean(0))
    print([cut(" a ", True), cut(" a ", False), cut(None, True)])
    s = "\t\n\x0b\x0c\r xyhello worldyx \r\x0c\x0b\n\t"
    show("strip", s.strip())
    show("lstrip", s.lstrip())
    show("rstrip", s.rstrip())
    show("strip_none", s.strip(None))
    t = s.strip()
    show("strip_xy", t.strip("xy"))
    show("lstrip_0", "000120".lstrip("0"))
    show("rstrip_slash", "a/b///".rstrip("/"))
    show("utf8", "ééxêé".strip("é"))
    show("utf8_left", "→→a→".lstrip("→"))
    show("fstring", f"  {t}\n".strip())
    tr = Trimmer("abcdef")
    show("user_strip", tr.strip())
    show("user_lstrip", tr.lstrip(2))
    show("user_rstrip", tr.rstrip(1, 2))
    print(floor(2.5) == 2)


if __name__ == "__main__":
    main()
