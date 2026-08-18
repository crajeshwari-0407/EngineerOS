import os
from dotenv import load_dotenv

load_dotenv()

import mysql.connector
import pandas as pd

# Connect to MySQL
connection = mysql.connector.connect(
    host="localhost",
    user="root",
    password=os.getenv("DB_PASSWORD"),
    database="EngineerOS"
)

# SQL Query
query = """
SELECT
    E.employee_name,
    COUNT(T.task_id) AS total_tasks,
    SUM(T.actual_hours) AS total_hours
FROM Employee E
JOIN Task T
ON E.employee_id = T.employee_id
GROUP BY E.employee_name;
"""

# Read data into a DataFrame
df = pd.read_sql(query, connection)

# Display the result
print("\nEmployee Performance Report\n")
print(df)

# Close connection
connection.close()
