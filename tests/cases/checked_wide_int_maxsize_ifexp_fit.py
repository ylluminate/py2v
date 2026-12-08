import sys

n = 3
far = sys.maxsize if n > 0 else 0
near = 0 if n > 0 else sys.maxsize
low = -sys.maxsize - 1
print(far - 1, near + 1, (low if n > 0 else 0) + 1)
print(-1 if far == sys.maxsize else far, (far if n < 0 else n) + 1)
