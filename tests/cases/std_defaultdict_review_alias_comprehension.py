import string as s


class Box:
    def __init__(self, digits: str) -> None:
        self.digits = digits


def main() -> None:
    boxes: list[Box] = [Box("one"), Box("two")]
    print([s.digits for s in boxes])


if __name__ == "__main__":
    main()
