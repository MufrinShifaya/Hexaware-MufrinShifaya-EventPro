
import csv
from datetime import datetime

seen = set()
duplicates = []

with open("orders.csv", "r") as file:
    reader = csv.reader(file)
    next(reader)

    total_orders = 0

    for row in reader:
        total_orders += 1

        order_id = row[0]
        customer_id = row[1]
        amount = row[2]
        order_time = datetime.strptime(row[3], "%Y-%m-%d %H:%M:%S")

        minute = order_time.strftime("%Y-%m-%d %H:%M")

        key = (customer_id, amount, minute)

        if key in seen:
            duplicates.append(order_id)
        else:
            seen.add(key)

print("Total Orders:", total_orders)
print("Duplicate Order IDs:", duplicates)
print("Total Duplicate Orders:", len(duplicates))
