def longest_run(claim_counts, threshold):
    best_start = -1
    best_length = 0
    current_start = -1
    current_length = 0

    for index in range(len(claim_counts)):
        if claim_counts[index] > threshold:
            if current_length == 0:
                current_start = index
            current_length += 1
            if current_length > best_length:
                best_length = current_length
                best_start = current_start
        else:
            current_length = 0
            current_start = -1

    return best_start, best_length

daily_claims = [80, 120, 130, 150, 90, 110, 115, 125, 140, 70, 105]
start, length = longest_run(daily_claims, 100)

print("Daily Claim Counts:", daily_claims)
print("Threshold: More than 100 claims")
print("Longest Consecutive Run:", length, "days")
if length > 0:
    print("Day Numbers:", list(range(start + 1, start + length + 1)))
else:
    print("No day exceeded the threshold.")
