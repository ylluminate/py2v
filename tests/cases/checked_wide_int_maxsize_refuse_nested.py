import sys

n = 2
dist = [[sys.maxsize] * n for _ in range(n)]
print(dist[0][1] + dist[1][0])
