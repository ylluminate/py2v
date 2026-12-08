import sys

n = 3
far = 0 if n < 0 else sys.maxsize
print(far, (far if n > 0 else 0) + 1)
