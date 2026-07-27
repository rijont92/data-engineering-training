# Data Pipeline Thinking - Day 3

## Chosen business
Restaurant

## Source Data
Customer orders come from the restaurant POS / ordering system.
Each event includes: customer name, menu item, quantity, unit price, and order status.

## Ingestion
Orders are collected from the ordering system and loaded into SQL tables.
In this practice, ingestion is simulated with `INSERT INTO food_orders`.

## Storage
Data is stored in database tables with a clear raw-to-clean path:

- `raw_food_orders` — source / landing copy of ingested orders
- `clean_food_orders` — validated rows used for reporting
- Practice table used in this folder: `food_orders`

## Cleaning
Cleaning improves trust before reporting. Examples:

- Remove duplicate `order_id` values
- Fix incorrect prices or quantities
- Reject missing customer names
- Keep only allowed statuses: `completed`, `pending`, `cancelled`

## Transformation
Raw rows are transformed into useful metrics:

- `total_amount = quantity * price`
- Most popular food items by completed sales
- Completed sales revenue only (exclude pending/cancelled)

## Business Output
Final trusted outputs for managers:

- `completed_revenue_by_item` — revenue by food item from completed orders
- `daily_sales_report` — completed sales totals for the day
- Popular item ranking and cancelled-order investigation list

## Business questions we can answer

1. Which food item generates the most completed revenue?
2. How many orders are completed, pending, or cancelled?
3. How much money did the restaurant earn from completed orders only?
4. Which single completed order generated the highest revenue?

## Possible data problems

1. Duplicate customer orders
2. Incorrect prices or quantities
3. Missing customer information
4. Pending/cancelled orders incorrectly counted as revenue
