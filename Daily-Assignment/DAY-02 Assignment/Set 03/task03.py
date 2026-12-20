
from collections import deque

def bfs_shortest_route(graph, start, destination):
    if start not in graph or destination not in graph:
        return None

    queue = deque([(start, [start])])
    visited = {start}

    while queue:
        node, path = queue.popleft()

        if node == destination:
            return path

        for neighbour in graph[node]:
            if neighbour not in visited:
                visited.add(neighbour)
                queue.append((neighbour, path + [neighbour]))

    return None


def dfs_reachable(graph, start):
    if start not in graph:
        return []

    visited = set()
    order = []

    def visit(node):
        visited.add(node)
        order.append(node)

        for neighbour in graph[node]:
            if neighbour not in visited:
                visit(neighbour)

    visit(start)
    return order


hub_graph = {
    "H1": ["H2", "H3"],
    "H2": ["H4", "H5"],
    "H3": ["H6"],
    "H4": ["H7"],
    "H5": ["H7", "H8"],
    "H6": ["H8"],
    "H7": ["H9"],
    "H8": ["H9", "H10"],
    "H9": [],
    "H10": []
}

print("Adjacency List:")
for hub in hub_graph:
    print(hub, ":", hub_graph[hub])

print("Fewest-Hop Route H1 to H9:", bfs_shortest_route(hub_graph, "H1", "H9"))

print("Hubs Reachable from Central Depot H1 (DFS):", dfs_reachable(hub_graph, "H1"))

print("Empty Graph:", bfs_shortest_route({}, "H1", "H9"))

print("Unreachable Route:", bfs_shortest_route(hub_graph, "H1", "H99"))

print("DFS from H9:", dfs_reachable(hub_graph, "H9"))
