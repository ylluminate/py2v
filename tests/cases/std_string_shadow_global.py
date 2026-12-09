from string import digits


def setup() -> None:
    global digits
    digits = "xyz"


def main() -> None:
    setup()
    print(digits)


if __name__ == "__main__":
    main()
