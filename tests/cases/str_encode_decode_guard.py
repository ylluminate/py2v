from math import *


class Codec:
    def __init__(self, tag: str) -> None:
        self.tag = tag

    def encode(self, text: str) -> str:
        return self.tag + text

    def decode(self, raw: str) -> str:
        return raw[len(self.tag):]


def roundtrip(s: str) -> str:
    data = s.encode()
    return data.decode()


def main() -> None:
    s = "hello"
    b = s.encode()
    print(b)
    print(b.decode())
    print(b"hi".decode("utf-8"))
    print("hi".encode("utf-8"))
    print(roundtrip("abc"))
    codec = Codec("x:")
    secret = codec.encode("abc")
    print(secret)
    print(codec.decode(secret))
    print(len(b))


main()
