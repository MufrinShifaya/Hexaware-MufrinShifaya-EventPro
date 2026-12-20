
def busiest_window(requests, window_size):
    if len(requests) < window_size:
        return None

    current_sum = sum(requests[:window_size])
    max_sum = current_sum
    best_start = 0

    for i in range(window_size, len(requests)):
        current_sum += requests[i] - requests[i - window_size]

        if current_sum > max_sum:
            max_sum = current_sum
            best_start = i - window_size + 1

    return best_start, best_start + window_size - 1, max_sum


requests = []

for hour in range(24):
    for minute in range(60):
        if 6 <= hour < 9:
            requests.append(100)
        else:
            requests.append(20)

result = busiest_window(requests, 180)

if result:
    start, end, total = result

    print("Total Minutes:", len(requests))
    print("Window Size:", 180, "minutes")
    print("Busiest Window: Minute", start, "to Minute", end)
    print("Total Requests:", total)
    print("Average Requests Per Minute:", total / 180)
    print("Average Requests Per Hour:", total / 3)
else:
    print("Not enough data")
