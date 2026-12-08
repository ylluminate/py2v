import sys

n = 3
print(max(sys.maxsize, n) - 1)
pair = [n, 4]
ends = [-sys.maxsize - 1, sys.maxsize]
print(max(pair), min(ends) - 1)
