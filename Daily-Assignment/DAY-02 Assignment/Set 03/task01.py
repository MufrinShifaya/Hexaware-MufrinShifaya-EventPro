
class Node:
    def __init__(self, code):
        self.value = code
        self.left = None
        self.right = None


class BST:
    def __init__(self):
        self.root = None

    def insert(self, code):
        if self.root is None:
            self.root = Node(code)
            return

        current = self.root

        while True:
            if code < current.value:
                if current.left is None:
                    current.left = Node(code)
                    return
                current = current.left

            elif code > current.value:
                if current.right is None:
                    current.right = Node(code)
                    return
                current = current.right

            else:
                return

    def search(self, code):
        current = self.root

        while current:
            if current.value == code:
                return True

            if code < current.value:
                current = current.left
            else:
                current = current.right

        return False

    def height(self, node):
        if node is None:
            return 0

        left_height = self.height(node.left)
        right_height = self.height(node.right)

        return 1 + max(left_height, right_height)


hub_codes = ["HUB-D", "HUB-B", "HUB-F", "HUB-A", "HUB-C", "HUB-E", "HUB-G"]

tree = BST()

for code in hub_codes:
    tree.insert(code)

print("Hub Codes:", hub_codes)
print("Search HUB-E:", tree.search("HUB-E"))
print("Height (number of levels):", tree.height(tree.root))

sorted_tree = BST()

for code in ["HUB-A", "HUB-B", "HUB-C", "HUB-D", "HUB-E"]:
    sorted_tree.insert(code)

print("Height after sorted insertion:", sorted_tree.height(sorted_tree.root))

print("Search HUB-Z:", tree.search("HUB-Z"))
print("Empty Tree Height:", BST().height(None))
