class Node:
    def __init__(self, claim_id):
        self.value = claim_id
        self.left = None
        self.right = None

class BST:
    def __init__(self):
        self.root = None

    def insert(self, claim_id):
        if self.root is None:
            self.root = Node(claim_id)
            return
        current = self.root
        while True:
            if claim_id < current.value:
                if current.left is None:
                    current.left = Node(claim_id)
                    return
                current = current.left
            elif claim_id > current.value:
                if current.right is None:
                    current.right = Node(claim_id)
                    return
                current = current.right
            else:
                return

    def search(self, claim_id):
        current = self.root
        while current:
            if current.value == claim_id:
                return True
            if claim_id < current.value:
                current = current.left
            else:
                current = current.right
        return False

    def inorder(self, node, result):
        if node:
            self.inorder(node.left, result)
            result.append(node.value)
            self.inorder(node.right, result)

    def preorder(self, node, result):
        if node:
            result.append(node.value)
            self.preorder(node.left, result)
            self.preorder(node.right, result)

    def postorder(self, node, result):
        if node:
            self.postorder(node.left, result)
            self.postorder(node.right, result)
            result.append(node.value)

claim_ids = [105, 102, 110, 101, 104, 108, 115]
tree = BST()
for claim_id in claim_ids:
    tree.insert(claim_id)

inorder_result = []
preorder_result = []
postorder_result = []
tree.inorder(tree.root, inorder_result)
tree.preorder(tree.root, preorder_result)
tree.postorder(tree.root, postorder_result)

print("Claim IDs:", claim_ids)
print("Inorder:", inorder_result)
print("Preorder:", preorder_result)
print("Postorder:", postorder_result)
print("Search Claim 108:", tree.search(108))
print("Inorder gives sorted order because it visits Left, Root, Right.")
