# lastly, using the cursor to open the csv data and send it to the database with all the rows and columns. 

import psycopg2
from config import password
import os

# Database connection parameters
params = {
    "host": "localhost",
    "dbname": "supermarket_sales",
    "user": "postgres",
    "password": password,
    "port": "5433"
}

# CSV file location
csv_file = os.path.join("DATA", "SuperMarket Analysis 2.csv")

# Connect to PostgreSQL
conn = psycopg2.connect(**params)

try:
    with conn.cursor() as cursor:

        # Load CSV data into PostgreSQL
        with open(csv_file, "r", encoding="utf-8") as file:

            copy_command = """
                COPY market.supermarket_sales (
                    invoice_id,
                    branch,
                    city,
                    customer_type,
                    gender,
                    product_line,
                    unit_price,
                    quantity,
                    tax_5_percent,
                    total,
                    sale_date,
                    sale_time,
                    payment,
                    cogs,
                    gross_margin_percentage,
                    gross_income,
                    rating
                )
                FROM STDIN
                WITH (FORMAT CSV, HEADER TRUE);
            """

            cursor.copy_expert(copy_command, file)

        # Count imported records
        cursor.execute("""
            SELECT COUNT(*)
            FROM market.supermarket_sales;
        """)

        total_records = cursor.fetchone()[0]

    conn.commit()

    print("CSV data imported successfully!")
    print(f"Total records in table: {total_records}")

except Exception as error:
    conn.rollback()
    print("Error:", error)

finally:
    conn.close()
    print("Database connection closed.")
