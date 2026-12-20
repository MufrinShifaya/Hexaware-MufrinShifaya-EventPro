appointments = [(1, 3), (2, 5), (3, 4), (4, 6), (5, 7)]

appointments.sort(key=lambda x: x[1])

dp = [0] * len(appointments)

for i in range(len(appointments)):
    dp[i] = 1

    for j in range(i):
        if appointments[j][1] <= appointments[i][0]:
            dp[i] = max(dp[i], dp[j] + 1)

print("DP Maximum Appointments:", max(dp))

count = 0
last_finish = 0

for start, finish in appointments:
    if start >= last_finish:
        count += 1
        last_finish = finish

print("Greedy Appointments:", count)