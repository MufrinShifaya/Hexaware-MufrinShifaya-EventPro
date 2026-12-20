queue = []
stack = []

for i in range(1, 6):
    queue.append("Patient" + str(i))
    stack.append("Patient" + str(i))

print("Walk-in Queue:", queue)

print("Serving Patients:")
while queue:
    print(queue.pop(0))

print("Recent Patients Stack:", stack)

print("Last Viewed Patient:", stack.pop())