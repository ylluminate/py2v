from string import digits


def show(digits: str) -> None:
    print(digits)
    print(digits[-1])


def main() -> None:
    show("xyz")


if __name__ == "__main__":
    main()
