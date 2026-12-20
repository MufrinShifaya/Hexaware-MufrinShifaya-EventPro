
from collections import deque

def bfs(graph, start):
    visited = {start}
    queue = deque([start])
    order = []

    while queue:
        node = queue.popleft()
        order.append(node)

        for neighbour in graph[node]:
            if neighbour not in visited:
                visited.add(neighbour)
                queue.append(neighbour)

    return order


def dfs(graph, start):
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


def has_cycle(graph):
    state = {node: 0 for node in graph}

    def visit(node):
        state[node] = 1

        for neighbour in graph[node]:
            if state[neighbour] == 1:
                return True

            if state[neighbour] == 0:
                if visit(neighbour):
                    return True

        state[node] = 2
        return False

    for node in graph:
        if state[node] == 0:
            if visit(node):
                return True

    return False


def deployment_order(graph):
    indegree = {node: 0 for node in graph}

    for node in graph:
        for neighbour in graph[node]:
            indegree[neighbour] += 1

    queue = deque(
        node for node in graph if indegree[node] == 0
    )

    order = []

    while queue:
        node = queue.popleft()
        order.append(node)

        for neighbour in graph[node]:
            indegree[neighbour] -= 1

            if indegree[neighbour] == 0:
                queue.append(neighbour)

    if len(order) != len(graph):
        return None

    return order


services = {
    "cart": ["pricing"],
    "pricing": ["inventory"],
    "inventory": ["payment"],
    "payment": ["notification"],
    "notification": []
}

print("Deployment Graph:", services)
print("BFS Order:", bfs(services, "cart"))
print("DFS Order:", dfs(services, "cart"))
print("Circular Dependency Detected:", has_cycle(services))

order = deployment_order(services)

if order:
    print("Valid Deployment Order:", order)
else:
    print("Deployment Not Possible: Circular Dependency")


cycle_graph = {
    "cart": ["pricing"],
    "pricing": ["inventory"],
    "inventory": ["cart"]
}

print("\nCircular Graph:", cycle_graph)
print("Circular Dependency Detected:", has_cycle(cycle_graph))
print("Deployment Order:", deployment_order(cycle_graph))
