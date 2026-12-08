import sys


class Best:
    def __init__(self) -> None:
        self.value: int = sys.maxsize


b = Best()
print(b.value + 1)
