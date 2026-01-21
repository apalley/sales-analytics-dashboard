import pandas as pd
import sqlite3

#read csv
print("Reading CSV file...")
df = pd.read_csv('data/Sample - Superstore.csv', encoding = 'latin-1')

#show basic info
print(f"\nLoaded {len(df)} rows and {len(df.columns)} columns")
print(f"\nColumn names:")
print(df.columns.tolist())

#clean column names (remove spaces, special characters, make lowercase)
df.columns = df.columns.str.lower().str.replace(' ', '_').str.replace('-', '_')

print(f"\nCleaned column names:")
print(df.columns.tolist())

#show first few rows
print(f"\nFirst 3 rows:")
print(df.head(3))

#connect to SQLite database (creates file if it doesn't exist)
print("\nCreating SQLite database...")
conn = sqlite3.connect('superstore.db')

#load dataframe into database as 'orders' table
df.to_sql('orders', conn, if_exists = 'replace', index = False)

print(f"Successfully loaded {len(df)} rows into 'orders' table")

#test: run a simple query
test_query = "SELECT COUNT(*) as count FROM orders"
result = pd.read_sql_query(test_query, conn)
print(f"\nVerification: Database contains {result['count'][0]} rows")

conn.close()
print("\nDatabase setup complete! File: superstore.db")