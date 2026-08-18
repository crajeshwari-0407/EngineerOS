print("Program Started")

import matplotlib.pyplot as plt

print("Matplotlib Imported")

plt.figure(figsize=(6,6))
plt.pie([2,3,1], labels=["High","Medium","Low"], autopct="%1.1f%%")
plt.title("Test Pie Chart")

print("About to show chart")

plt.show()

print("Program Finished")