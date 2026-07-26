# Day 3 SQL Foundations Practice

This folder contains SQL practice from the Unity Tech Hub x Agilyti Data Engineering / Databricks Training.

## How to run

Run the SQL files in this order (SQLite / SQLiteOnline):

1. `setup.sql` — creates the orders table and inserts sample data
2. `sql_practice.sql` — beginner SELECT / WHERE / ORDER BY / LIMIT practice
3. `custom_business_table.sql` — restaurant business table and analytical queries

## Files

- `setup.sql` — Creates and inserts data into the orders table
- `sql_practice.sql` — SELECT, WHERE, ORDER BY, LIMIT, aliases, calculated columns
- `custom_business_table.sql` — Restaurant business table with analytical business questions
- `pipeline_thinking.md` — Restaurant data pipeline with concrete table and report names
- `daily_report.txt` — Short daily learning report
- `screenshots/` — Query result screenshots

## Tools used

- SQLiteOnline.com
- SQLite Database

## What I practiced

- CREATE TABLE
- INSERT INTO
- SELECT
- WHERE
- AND / OR
- ORDER BY
- LIMIT
- Aliases
- Calculated columns
- Data pipeline thinking

## Business Scenario

For the custom business challenge, I created a restaurant order management table.
The table stores customer orders, food items, quantities, prices, and order statuses.

Business questions answered in `custom_business_table.sql`:

- Which completed order generated the highest revenue?
- Which food item has the highest total completed amount?
- How much revenue came only from completed orders?
