
def greedy_refund(amount, denominations):
    count = 0
    used_coins = []

    for coin in denominations:
        while amount >= coin:
            amount = amount - coin
            count = count + 1
            used_coins.append(coin)

    return count, used_coins


def dp_refund(amount, denominations):
    dp = [amount + 1] * (amount + 1)
    choice = [0] * (amount + 1)

    dp[0] = 0

    for value in range(1, amount + 1):
        for coin in denominations:
            if coin <= value:
                if dp[value - coin] + 1 < dp[value]:
                    dp[value] = dp[value - coin] + 1
                    choice[value] = coin

    used_coins = []
    value = amount

    while value > 0:
        coin = choice[value]
        used_coins.append(coin)
        value = value - coin

    return dp[amount], used_coins


denominations = [4, 3, 1]
refund_amount = 6

print("Refund Amount:", refund_amount)
print("Denominations:", denominations)

greedy_count, greedy_coins = greedy_refund(refund_amount, denominations)

print("\nGreedy Approach")
print("Coins Used:", greedy_coins)
print("Minimum Coins:", greedy_count)

dp_count, dp_coins = dp_refund(refund_amount, denominations)

print("\nDynamic Programming")
print("Coins Used:", dp_coins)
print("Minimum Coins:", dp_count)
