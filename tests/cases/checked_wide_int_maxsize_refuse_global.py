import sys

far = 0


def reach() -> None:
    global far
    far = sys.maxsize


reach()
print(far + 1)
