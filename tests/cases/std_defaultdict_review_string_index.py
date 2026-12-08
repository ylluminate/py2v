import string
from string import digits


def main() -> None:
    print(digits[0])
    print(digits[-1])
    print(digits[1:3])
    print(string.ascii_lowercase[0], string.ascii_lowercase[-1], string.ascii_lowercase[1:3])


if __name__ == "__main__":
    main()
