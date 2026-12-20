
import csv

transactions = []

with open("transactions.csv", "r") as file:
    reader = csv.DictReader(file)

    for row in reader:
        transactions.append(row)

queue = []

for i in range(5):
    queue.append(transactions[i]["transactionId"])

print("Manual Review Queue:", queue)

print("\nFIFO Review Process:")

while len(queue) > 0:
    transaction = queue.pop(0)
    print("Reviewing:", transaction)


stack = []

for i in range(3):
    transaction = transactions[i]["transactionId"]
    stack.append(transaction)

print("\nAdjustment Stack:", stack)

print("\nUndo Last Adjustment:")

while len(stack) > 0:
    transaction = stack.pop()
    print("Reversing Adjustment for:", transaction)
