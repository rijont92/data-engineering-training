# Python vs SQL Comparison - Day 4

## Introduction

In this practice, I used the same orders dataset in two different ways:

* Python: using a list of dictionaries.
* SQL: using an orders table.

The goal was to understand that Python and SQL can solve the same data problems using different syntax.

Both approaches can:

* Filter records
* Calculate new values
* Sort data
* Limit results
* Create business summaries

---

# Task 1: Show completed orders

## Python approach:

In Python, I created a function called `filter_by_status()`.

Steps:

* Loop through the orders list.
* Check every order status.
* Compare `order["status"]` with `"completed"`.
* Add matching orders to a result list.
* Return and print the completed orders.

Example:

```python
def filter_by_status(orders, status):
    result = []

    for order in orders:
        if order["status"] == status:
            result.append(order)

    return result
```

Usage:

```python
filter_by_status(orders, "completed")
```

## SQL approach:

```sql
SELECT *
FROM orders
WHERE status = 'completed';
```

## What I understood:

Python uses a loop and if condition. SQL uses WHERE to filter rows.

---

# Task 2: Show orders with price greater than 100

## Python approach:

```python
def filter_by_price(orders, price):
    result = []
    for order in orders:
        if order["price"] > price:
            result.append(order)
    return result
```

## SQL approach:

```sql
SELECT *
FROM orders
WHERE price > 100;
```

---

# Task 3: Calculate total_amount

## Python approach:

```python
total_amount = order["quantity"] * order["price"]
```

## SQL approach:

```sql
SELECT customer_name, product, quantity, price,
       quantity * price AS total_amount
FROM orders;
```

---

# Task 4: Sort and get top records

## Python approach:

I used `sorted()` with a `key=` function (not manual nested-loop sorting):

```python
sorted_by_price = sorted(orders, key=lambda o: o["price"], reverse=True)
sorted_by_total = sorted(totals, key=lambda o: o["total_amount"], reverse=True)
top_orders = sorted_by_total[:3]
```

## SQL approach:

```sql
SELECT *
FROM orders
ORDER BY price DESC
LIMIT 3;
```

---

# Task 5: Completed revenue

## Python approach:

```python
def completed_revenue(orders):
    total = 0
    for order in orders:
        if order["status"] == "completed":
            total += order["quantity"] * order["price"]
    return total
```

## SQL approach:

```sql
SELECT SUM(quantity * price) AS completed_revenue
FROM orders
WHERE status = 'completed';
```

---

# Final Comparison

| Business Task           | Python                   | SQL                              |
| ----------------------- | ------------------------ | -------------------------------- |
| Filter completed orders | Loop + if condition      | WHERE status                     |
| Filter price values     | if price > value         | WHERE price > value              |
| Calculate total amount  | quantity * price in loop | quantity * price AS total_amount |
| Sort data               | sorted(..., key=...)     | ORDER BY                         |
| Get top records         | [:3]                     | LIMIT 3                          |
| Count values            | Dictionary counter       | COUNT + GROUP BY                 |
| Calculate revenue       | Loop + sum               | SUM()                            |

## Dataset sync note (feedback fix)

- Original shared dataset = **12 orders**
- Bonus rows added in both Python and SQL:
  - order 13: Blerina / Phone / 900 / completed
  - order 14: Valon / Notebook / 50 / completed
- Python reports separate results for the original 12-row dataset and the bonus 14-row dataset.
- On the original dataset, total_amount **700** is a tie (Arta Laptop completed and Dren Laptop pending).
- On the bonus dataset, the most valuable order is Blerina Phone with **900**.

## Final Understanding

Python works with lists and dictionaries and processes data step by step.

SQL works with tables and uses queries to retrieve and transform data.

The main idea I learned is that the same business question can be solved in both Python and SQL. The difference is only the way we write the instructions.
