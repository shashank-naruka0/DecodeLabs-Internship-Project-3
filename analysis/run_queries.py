"""
run_queries.py
--------------
Executes the SQL queries from queries/queries.sql against the SQLite
database and prints the results in a readable format.

Usage:
    python analysis/run_queries.py
"""

import sqlite3
import os

DB_PATH = os.path.join(os.path.dirname(__file__), "..", "database", "orders.db")


def run_query(cursor, title, query):
    print(f"\n{'=' * 70}\n{title}\n{'=' * 70}")
    cursor.execute(query)
    columns = [description[0] for description in cursor.description]
    rows = cursor.fetchall()

    print(" | ".join(columns))
    print("-" * 70)
    for row in rows:
        print(" | ".join(str(value) for value in row))


def main():
    conn = sqlite3.connect(DB_PATH)
    cur = conn.cursor()

    run_query(cur, "1. Overall Business Summary", """
        SELECT
            COUNT(*) AS total_orders,
            ROUND(SUM(total_price), 2) AS total_revenue,
            ROUND(AVG(total_price), 2) AS avg_order_value
        FROM orders;
    """)

    run_query(cur, "2. Revenue by Product (GROUP BY + SUM + AVG)", """
        SELECT
            product,
            COUNT(*) AS total_orders,
            ROUND(SUM(total_price), 2) AS total_revenue,
            ROUND(AVG(total_price), 2) AS avg_order_value,
            SUM(quantity) AS total_units_sold
        FROM orders
        GROUP BY product
        ORDER BY total_revenue DESC;
    """)

    run_query(cur, "3. Revenue by Payment Method", """
        SELECT
            payment_method,
            COUNT(*) AS total_orders,
            ROUND(SUM(total_price), 2) AS total_revenue,
            ROUND(AVG(total_price), 2) AS avg_order_value
        FROM orders
        GROUP BY payment_method
        ORDER BY total_revenue DESC;
    """)

    run_query(cur, "4. Revenue Impact of Cancelled / Returned Orders (WHERE + GROUP BY)", """
        SELECT
            order_status,
            COUNT(*) AS order_count,
            ROUND(SUM(total_price), 2) AS revenue_impact
        FROM orders
        WHERE order_status IN ('Cancelled', 'Returned')
        GROUP BY order_status;
    """)

    run_query(cur, "5. Coupon Effectiveness", """
        SELECT
            coupon_code,
            COUNT(*) AS total_orders,
            ROUND(AVG(total_price), 2) AS avg_order_value,
            ROUND(SUM(total_price), 2) AS total_revenue
        FROM orders
        GROUP BY coupon_code
        ORDER BY total_revenue DESC;
    """)

    run_query(cur, "6. Top 5 Customers by Total Spend (ORDER BY + LIMIT)", """
        SELECT
            customer_id,
            COUNT(*) AS total_orders,
            ROUND(SUM(total_price), 2) AS total_spent
        FROM orders
        GROUP BY customer_id
        ORDER BY total_spent DESC
        LIMIT 5;
    """)

    run_query(cur, "7. Orders & Revenue by Year", """
        SELECT
            strftime('%Y', order_date) AS order_year,
            COUNT(*) AS total_orders,
            ROUND(SUM(total_price), 2) AS total_revenue
        FROM orders
        GROUP BY order_year
        ORDER BY order_year;
    """)

    conn.close()


if __name__ == "__main__":
    main()
