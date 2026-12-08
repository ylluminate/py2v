import sys

LOWEST = -sys.maxsize - 1
highest = sys.maxsize
print(highest, LOWEST, -highest)
print(sys.maxsize - 1, -sys.maxsize, +highest)
print(LOWEST + highest, highest - 1 + 1)
big = 9223372036854775807
print(-big, -big - 1, -(-big))
