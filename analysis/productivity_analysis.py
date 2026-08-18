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

# SQL Query to find delayed tasks
query = """
SELECT
    task_name,
    estimated_hours,
    actual_hours,
    (actual_hours - estimated_hours) AS delay_hours
FROM Task
WHERE actual_hours > estimated_hours;
"""

# Read data into Pandas DataFrame
df = pd.read_sql(query, connection)

print("\nDelayed Tasks Report\n")
print(df)

# Calculate total delay
total_delay = df["delay_hours"].sum()

print("\nTotal Delay Hours:", total_delay)

# Close connection
connection.close()
