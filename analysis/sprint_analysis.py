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

query = """
SELECT
    S.sprint_name,
    COUNT(T.task_id) AS total_tasks
FROM Sprint S
JOIN Task T
ON S.sprint_id = T.sprint_id
GROUP BY S.sprint_id, S.sprint_name
ORDER BY S.sprint_id;
"""

df = pd.read_sql(query, connection)

print("\nSprint Performance Report\n")
print(df)

connection.close()
