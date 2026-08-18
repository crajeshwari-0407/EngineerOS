import os
from dotenv import load_dotenv

load_dotenv()

import mysql.connector
import pandas as pd
import matplotlib.pyplot as plt

# Connect to MySQL
connection = mysql.connector.connect(
    host="localhost",
    user="root",
    password=os.getenv("DB_PASSWORD"),
    database="EngineerOS"
)

# Employee Productivity
query = """
SELECT
    E.employee_name,
    SUM(T.actual_hours) AS total_hours
FROM Employee E
JOIN Task T
ON E.employee_id = T.employee_id
GROUP BY E.employee_name;
"""

df = pd.read_sql(query, connection)

plt.figure(figsize=(8,5))
plt.bar(df["employee_name"], df["total_hours"])
plt.title("Employee Productivity")
plt.xlabel("Employee")
plt.ylabel("Total Hours Worked")

plt.savefig("images/employee_productivity.png")

plt.show()

connection.close()
