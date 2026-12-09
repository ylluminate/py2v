from collections import defaultdict
from typing import Any

class Box:
    value: Any

    def __init__(self):
        self.value = 0

if __name__ == "__main__":
    d = defaultdict(Box)
    a = d["a"]
    b = d["b"]
    print(a == b)
