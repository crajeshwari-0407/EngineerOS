import os
from dotenv import load_dotenv

load_dotenv()

import mysql.connector
import matplotlib.pyplot as plt

connection = mysql.connector.connect(
    host="localhost",
    user="root",
    password=os.getenv("DB_PASSWORD"),
    database="EngineerOS"
)

cursor = connection.cursor()

cursor.execute("""
SELECT E.employee_name,
       SUM(T.actual_hours) AS total_hours
FROM Employee E
JOIN Task T
ON E.employee_id = T.employee_id
GROUP BY E.employee_name
ORDER BY total_hours DESC;
""")

data = cursor.fetchall()

employees = []
hours = []

for row in data:
    employees.append(row[0])
    hours.append(row[1])

plt.figure(figsize=(8,5))
plt.bar(employees, hours)

plt.title("Employee Productivity")
plt.xlabel("Employee")
plt.ylabel("Total Hours Worked")

# Save the graph as an image
plt.savefig("images/employee_productivity_bar.png")

# Display the graph
plt.show()

cursor.close()
connection.close()
