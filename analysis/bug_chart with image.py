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
SELECT severity, COUNT(*)
FROM Bug
GROUP BY severity
""")

data = cursor.fetchall()

labels = []
sizes = []

for row in data:
    labels.append(row[0])
    sizes.append(row[1])

plt.figure(figsize=(6,6))
plt.pie(sizes, labels=labels, autopct='%1.1f%%')
plt.title("Bug Severity Distribution")
plt.savefig("images/bug_severity_chart.png")
plt.show()

cursor.close()
connection.close()
