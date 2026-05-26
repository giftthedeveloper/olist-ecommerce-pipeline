import time
import psycopg2
import pandas as pd
DB_CONFIG = {
    "host": "olist_postgres",
    "database": "olist_db",
    "user": "olist_user",
    "password": "olist_password",
    "port": 5632
}

MAX_RETRIES = 5
RETRY_DELAY = 2

connection = None

for attempt in range(1, MAX_RETRIES + 1):
    try:
        connection = psycopg2.connect(**DB_CONFIG)
        print("Database connected successfully")
        break

    except Exception as e:
        print(f"Attempt {attempt} failed")
        print(f"Error: {e}")

        if attempt < MAX_RETRIES:
            print(f"Retrying in {RETRY_DELAY} seconds...\n")
            time.sleep(RETRY_DELAY)
        else:
            print("Database connection failed after maximum retries")

if connection:
    # TODO: do your ingestion work here
