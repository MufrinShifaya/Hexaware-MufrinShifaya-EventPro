class Node:
    def __init__(self, value):
        self.value = value
        self.left = None
        self.right = None

class BST:
    def __init__(self):
        self.root = None

    def insert(self, value):
        if self.root is None:
            self.root = Node(value)
            return
        current = self.root
        while True:
            if value < current.value:
                if current.left is None:
                    current.left = Node(value)
                    return
                current = current.left
            elif value > current.value:
                if current.right is None:
                    current.right = Node(value)
                    return
                current = current.right
            else:
                return

    def search(self, value):
        current = self.root
        while current:
            if current.value == value:
                return True
            if value < current.value:
                current = current.left
            else:
                current = current.right
        return False

    def inorder(self, node):
        if node:
            self.inorder(node.left)
            print(node.value, end=" ")
            self.inorder(node.right)

    def preorder(self, node):
        if node:
            print(node.value, end=" ")
            self.preorder(node.left)
            self.preorder(node.right)

    def postorder(self, node):
        if node:
            self.postorder(node.left)
            self.postorder(node.right)
            print(node.value, end=" ")

categories = [
    "Electronics", "Books", "Clothing", "Beauty", "Furniture",
    "Computers", "Footwear", "Groceries", "Home", "Jewellery",
    "Kitchen", "Laptops", "Mobiles", "Sports", "Toys"
]

tree = BST()
for category in categories:
    tree.insert(category)

print("Product Categories:", categories)
print("Inorder Traversal:", end=" ")
tree.inorder(tree.root)
print("\nPreorder Traversal:", end=" ")
tree.preorder(tree.root)
print("\nPostorder Traversal:", end=" ")
tree.postorder(tree.root)
print("\nSearch Mobiles:", tree.search("Mobiles"))
print("Search Pharmacy:", tree.search("Pharmacy"))
