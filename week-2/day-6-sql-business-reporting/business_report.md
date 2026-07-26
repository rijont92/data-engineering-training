# Business Report - Day 6 SQL Business Reporting Sprint

All numbers below were verified by re-running the SQL scripts in this folder.


## 1. Total orders
There are **14** total orders in the system.

Source: `basic_aggregations.sql` / `setup.sql`


## 2. Completed orders
There are **10** completed orders.

Source: `basic_aggregations.sql`


## 3. Pending orders
There are **2** pending orders.


## 4. Cancelled orders
There are **2** cancelled orders.


## 5. Completed revenue
The total completed revenue is **1639**.

Only completed orders are counted because pending and cancelled orders are not real revenue.

Source: `basic_aggregations.sql` / `join_reports.sql`


## 6. Product with highest completed revenue
**Laptop** generated the highest completed revenue with **700**.

Source: `group_by_reports.sql` / `join_reports.sql`


## 7. Category with highest completed revenue
**Electronics** generated the highest completed revenue with **1240**.

Source: `bonus_reports.sql` / `join_reports.sql`


## 8. City with most orders
**Prishtina** has the highest number of orders with **5** orders.

Source: `join_reports.sql`


## 9. City with highest completed revenue
**Vushtrri** generated the highest completed revenue with **750**.

Source: `bonus_reports.sql` / `join_reports.sql`


## 10. Customer with highest completed revenue
**Arta** generated the highest completed revenue with **700**.

Source: `join_reports.sql`


## 11. Customers with more than one order
Customers with more than one order:

- Arta
- Blend
- Dren
- Elira

Source: `group_by_reports.sql`


## 12. Orders that should not count as real revenue
The following orders should not count as real revenue:

- Pending orders
- Cancelled orders

These orders represent possible or lost sales but not completed transactions.


## 13. One business recommendation
The company should focus on Electronics (1240 completed revenue) and support Vushtrri as the highest completed-revenue city (750), while investigating why Prishtina has the most orders but lower completed revenue.


## 14. One data quality or reporting risk
A reporting risk is incorrect order status updates. If pending or cancelled orders are included as completed revenue, business decisions may be inaccurate.


## 15. What this report would help a manager decide
This report helps managers understand sales performance, identify valuable customers and products, compare cities, and make better business decisions.
