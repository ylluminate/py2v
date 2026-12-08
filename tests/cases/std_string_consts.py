import string
from string import ascii_uppercase, ascii_lowercase, ascii_letters, digits, punctuation


def main() -> None:
    print(ascii_uppercase)
    print(ascii_lowercase)
    print(ascii_letters)
    print(digits)
    print(punctuation)
    print(string.ascii_letters)
    print(string.digits)
    print("Q" in ascii_uppercase, "q" in ascii_uppercase)
    print("7" in string.digits, "!" in punctuation)
    print(len(string.punctuation))


main()
