import sys


def shortest(graph: list[list[int]], src: int) -> None:
    n = len(graph)
    dist = [sys.maxsize] * n
    dist[src] = 0
    seen = [False] * n
    for _ in range(n):
        u = -1
        for i in range(n):
            if not seen[i] and (u == -1 or dist[i] < dist[u]):
                u = i
        seen[u] = True
        for v in range(n):
            if graph[u][v] > 0 and not seen[v] and dist[u] + graph[u][v] < dist[v]:
                dist[v] = dist[u] + graph[u][v]
    print(dist)


shortest([[0, 4, 0, 0], [4, 0, 0, 0], [0, 0, 0, 7], [0, 0, 7, 0]], 0)
