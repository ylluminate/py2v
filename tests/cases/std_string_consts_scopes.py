import string
from string import digits


class Alphabet:
    def capitals(self) -> str:
        return string.ascii_uppercase


def pick(alphabet: str = string.ascii_lowercase) -> str:
    return alphabet[0]


def show(digits: str) -> str:
    return digits + "!"


def local() -> str:
    from string import punctuation

    return punctuation[0]


def main() -> None:
    def inner() -> str:
        return string.digits

    print(Alphabet().capitals(), inner())
    print(pick(), pick("xyz"), show("a"), digits, local())


if __name__ == "__main__":
    main()
