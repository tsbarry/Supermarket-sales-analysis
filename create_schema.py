# second, use psycopg2 and conn.cursor to connect and access the schema and read it.
import psycopg2
from config import password

params = {
    "host": "localhost",
    "dbname": "supermarket_sales",
    "user": "postgres",
    "password": password,
    "port": "5433"
}

conn = psycopg2.connect(**params)

try:
    with conn.cursor() as cursor:

        # Execute the SQL schema file
        with open("schema.sql", "r") as schema:
            queries = schema.read()
            cursor.execute(queries)

        print("Schema and table created successfully!")

        # Verify that the table exists
        cursor.execute("""
            SELECT table_schema, table_name
            FROM information_schema.tables
            WHERE table_schema = 'market';
        """)

        print("Tables found:", cursor.fetchall())

    conn.commit()

except Exception as error:
    conn.rollback()
    print("Error:", error)

finally:
    conn.close()
    print("Database connection closed.")