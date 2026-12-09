import string
from string import ascii_uppercase, digits


def main() -> None:
    for ch in digits:
        print(ch)
    for ch in string.ascii_lowercase[:3]:
        print(ch, string.ascii_lowercase.index(ch))
    print([ch for ch in digits if ch in "135"])
    print(list(digits)[:2], sorted(digits)[0], "".join(reversed(digits)))
    for i, ch in enumerate(ascii_uppercase[:2]):
        print(i, ch)
    print(f"{digits}! {string.ascii_uppercase[:2]}")


if __name__ == "__main__":
    main()
