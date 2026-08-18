import os
import mysql.connector
from dotenv import load_dotenv

# Load environment variables from .env
load_dotenv()

# Connect to MySQL Database
connection = mysql.connector.connect(
    host=os.getenv("DB_HOST"),
    user=os.getenv("DB_USER"),
    password=os.getenv("DB_PASSWORD"),
    database=os.getenv("DB_NAME")
)

# Check if connection is successful
if connection.is_connected():
    print("Connected Successfully to EngineerOS Database!")

# Create a cursor
cursor = connection.cursor()

# Execute SQL query
cursor.execute("SELECT * FROM Employee")

# Fetch all records
rows = cursor.fetchall()

print("\nEmployee Table:\n")

for row in rows:
    print(row)

# Close cursor and connection
cursor.close()
connection.close()

print("\nConnection Closed.")