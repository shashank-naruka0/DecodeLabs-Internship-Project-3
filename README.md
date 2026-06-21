# SQL Data Analysis — E-Commerce Orders

**Project 3 of personal finance research internship**
Goal: Use SQL to extract business insights from a real order-level dataset.

## Overview

This project applies core SQL skills — `SELECT`, `WHERE`, `ORDER BY`, `GROUP BY`,
and aggregate functions (`COUNT`, `SUM`, `AVG`) — to a 1,200-row e-commerce
orders dataset to answer practical business questions: which products earn
the most revenue, which payment methods customers prefer, how much revenue is
lost to cancellations and returns, and which marketing channels drive the
highest-value orders.

## Dataset

| Column | Description |
|---|---|
| `order_id` | Unique order identifier |
| `order_date` | Date the order was placed (2023–2025) |
| `customer_id` | Unique customer identifier |
| `product` | One of: Chair, Desk, Laptop, Monitor, Phone, Printer, Tablet |
| `quantity` | Units purchased in the order |
| `unit_price` | Price per unit ($) |
| `shipping_address` | Shipping street address |
| `payment_method` | Credit Card, Debit Card, Online, Cash, Gift Card |
| `order_status` | Shipped, Delivered, Cancelled, Returned, Pending |
| `tracking_number` | Shipment tracking number |
| `items_in_cart` | Total items in the customer's cart at checkout |
| `coupon_code` | Coupon applied (or "No Coupon") |
| `referral_source` | Marketing channel: Instagram, Facebook, Google, Email, Referral |
| `total_price` | Final order value ($) |

1,200 rows, no missing values.

## Project Structure

```
sql-data-analysis-orders/
├── README.md
├── data/
│   └── orders.csv          # Raw dataset (CSV, source of truth)
├── database/
│   └── orders.db           # SQLite database built from the dataset
├── queries/
│   └── queries.sql         # All SQL queries, organized by concept
└── analysis/
    └── run_queries.py      # Python script that runs the queries and prints results
```

## How to Run

**Option A — SQLite directly**
```bash
sqlite3 database/orders.db
.read queries/queries.sql
```

**Option B — Python**
```bash
pip install pandas
python analysis/run_queries.py
```

**Option C — Any SQL engine**
Import `data/orders.csv` into MySQL/PostgreSQL/Excel Power Query and run the
queries from `queries/queries.sql` (minor syntax tweaks may be needed —
e.g. SQLite's `strftime()` vs MySQL's `DATE_FORMAT()`).

## Query Concepts Covered

| Section | Concepts |
|---|---|
| 1. Basic SELECT | `SELECT`, `DISTINCT`, `LIMIT` |
| 2. Filtering | `WHERE`, `AND`/`OR`, `IN`, `BETWEEN`, `!=` |
| 3. Sorting | `ORDER BY` (ASC/DESC, multi-column) |
| 4. Grouping | `GROUP BY` on single columns and derived date parts |
| 5. Aggregation | `COUNT`, `SUM`, `AVG`, `HAVING`, combined `WHERE` + `GROUP BY` + aggregates |

## Key Insights

- **Overall**: 1,200 orders generated **$1,264,761.96** in total revenue, with an average order value of **$1,053.97**.
- **Best-selling product by revenue**: **Chairs** lead with $195,620 across 178 orders, narrowly ahead of Printers ($195,613) and Laptops ($192,127). Phones generated the least revenue ($151,722).
- **Payment methods**: Credit Card orders have both the highest total revenue ($263,848) and the highest average order value ($1,127.55), while Debit Card has the lowest average order value ($1,001.56).
- **Cancellations & returns hurt revenue**: 250 Cancelled orders ($276,396) and 247 Returned orders ($243,278) together represent over **41% of all orders** and roughly **41% of gross revenue** — a significant area for operational improvement.
- **Coupons**: Orders with the FREESHIP coupon have the highest average order value ($1,070.41) and total revenue ($335,037), suggesting free-shipping incentives encourage larger purchases more than percentage discounts (SAVE10, WINTER15).
- **Marketing channels**: Facebook-referred customers have the highest average order value ($1,098.29), while Referral-driven orders have the lowest ($1,021.69) despite being a similarly sized channel.
- **Year-over-year**: Orders and revenue have declined each year in the dataset — 2023 ($552,643 / 510 orders) → 2024 ($480,236 / 459 orders) → 2025 partial-year ($231,883 / 231 orders) — worth flagging for trend analysis once the full 2025 data is available.

## Skills Demonstrated

- Writing and organizing `SELECT` queries for business reporting
- Filtering data with `WHERE`, including compound and range conditions
- Sorting results with `ORDER BY` for ranking analysis
- Grouping and summarizing data with `GROUP BY` and `HAVING`
- Aggregate functions: `COUNT`, `SUM`, `AVG`
- Building a relational database (SQLite) from a raw spreadsheet using Python (pandas + sqlite3)

---
*Part of a personal finance research internship project series.*
