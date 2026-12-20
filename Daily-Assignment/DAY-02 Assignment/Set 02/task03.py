from collections import deque

def shortest_path(graph, start, destination):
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

def has_cycle(graph):
    state = {node: 0 for node in graph}
    def visit(node):
        state[node] = 1
        for neighbour in graph[node]:
            if state[neighbour] == 1:
                return True
            if state[neighbour] == 0 and visit(neighbour):
                return True
        state[node] = 2
        return False
    for node in graph:
        if state[node] == 0 and visit(node):
            return True
    return False

approval_graph = {
    "registration": ["assessment"],
    "assessment": ["surveyor", "settlement"],
    "surveyor": ["settlement"],
    "settlement": []
}
print("Approval Graph:", approval_graph)
print("Shortest Path:", shortest_path(approval_graph, "registration", "settlement"))
print("Loop Detected:", has_cycle(approval_graph))

loop_graph = {
    "registration": ["assessment"],
    "assessment": ["surveyor"],
    "surveyor": ["assessment"],
    "settlement": []
}
print("Loop in Test Graph:", has_cycle(loop_graph))
