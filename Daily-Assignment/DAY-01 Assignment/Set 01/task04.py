
class OrderStack:
    def __init__(self):
        self.data = []

    def push(self, order):
        self.data.append(order)

    def pop(self):
        if len(self.data) == 0:
            return None
        return self.data.pop()


class DispatchQueue:
    def __init__(self):
        self.data = []

    def enqueue(self, order):
        self.data.append(order)

    def dequeue(self):
        if len(self.data) == 0:
            return None
        return self.data.pop(0)


print("Custom Stack - Undo Order Edit")

stack = OrderStack()
stack.push("Order 101 edited")
stack.push("Order 102 edited")
stack.push("Order 103 edited")

print("Undo Last Edit:", stack.pop())
print("Remaining Edits:", stack.data)

print("\nCustom Queue - Dispatch Line")

queue = DispatchQueue()
queue.enqueue("Order 101")
queue.enqueue("Order 102")
queue.enqueue("Order 103")

print("Dispatch Next:", queue.dequeue())
print("Remaining Orders:", queue.data)


print("\nBuilt-in Stack")

built_stack = []
built_stack.append("Order 101 edited")
built_stack.append("Order 102 edited")
built_stack.append("Order 103 edited")

print("Undo Last Edit:", built_stack.pop())
print("Remaining Edits:", built_stack)


print("\nBuilt-in Queue")

from collections import deque

built_queue = deque()
built_queue.append("Order 101")
built_queue.append("Order 102")
built_queue.append("Order 103")

print("Dispatch Next:", built_queue.popleft())
print("Remaining Orders:", list(built_queue))
