import string as s


class Box:
    def __init__(self, digits: str) -> None:
        self.digits = digits


def main() -> None:
    s = Box("mine")
    print(s.digits)


if __name__ == "__main__":
    main()
