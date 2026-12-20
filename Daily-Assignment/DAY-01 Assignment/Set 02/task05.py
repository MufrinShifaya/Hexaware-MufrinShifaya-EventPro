
import csv

amounts = []

with open("transactions.csv", "r") as file:
    reader = csv.DictReader(file)
    for row in reader:
        amounts.append(float(row["amount"]))

minimum = amounts[0]
maximum = amounts[0]

for amount in amounts:
    if amount < minimum:
        minimum = amount
    if amount > maximum:
        maximum = amount

print("Brute Force:")
print("Lowest:", minimum)
print("Highest:", maximum)

def find_min_max(arr):
    if len(arr) == 1:
        return arr[0], arr[0]

    mid = len(arr) // 2
    left = find_min_max(arr[:mid])
    right = find_min_max(arr[mid:])

    return min(left[0], right[0]), max(left[1], right[1])

low, high = find_min_max(amounts)

print("\nDivide and Conquer:")
print("Lowest:", low)
print("Highest:", high)

print("Both Results Match:", minimum == low and maximum == high)
