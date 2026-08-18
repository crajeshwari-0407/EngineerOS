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
    severity,
    COUNT(*) AS total_bugs
FROM Bug
GROUP BY severity;
"""

# Read data
df = pd.read_sql(query, connection)

print("\nBug Severity Report\n")
print(df)

connection.close()
