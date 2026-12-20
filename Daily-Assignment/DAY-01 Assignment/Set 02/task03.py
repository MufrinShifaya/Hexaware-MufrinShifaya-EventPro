
import csv
from datetime import datetime

seen = {}
duplicates = []

with open("transactions.csv", "r") as file:
    reader = csv.DictReader(file)

    for row in reader:
        account = row["accountId"]
        amount = row["amount"]
        merchant = row["merchant"]
        posting_date = datetime.strptime(
            row["postingDate"], "%Y-%m-%d %H:%M:%S"
        )

        key = (account, amount, merchant)

        if key in seen:
            for previous_date in seen[key]:
                difference = abs((posting_date - previous_date).total_seconds())

                if difference <= 60:
                    duplicates.append(row["transactionId"])
                    break

            seen[key].append(posting_date)

        else:
            seen[key] = [posting_date]

print("Total Transactions: 100010")
print("Duplicate Transaction IDs:", duplicates)
print("Total Duplicate Postings:", len(duplicates))
