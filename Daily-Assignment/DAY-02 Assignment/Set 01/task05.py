def find_pairs(values, target):
    left = 0
    right = len(values) - 1
    pairs = []

    while left < right:
        total = values[left] + values[right]
        if total == target:
            pairs.append((values[left], values[right]))
            left += 1
            right -= 1
        elif total < target:
            left += 1
        else:
            right -= 1
    return pairs

order_values = [10, 15, 20, 25, 30, 35, 40, 45, 50]
gift_card_value = 60

print("Sorted Order Values:", order_values)
print("Gift Card Value:", gift_card_value)
print("Matching Pairs:", find_pairs(order_values, gift_card_value))
