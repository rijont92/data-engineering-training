# Day 15 - Advanced Relationships, Foreign Keys, Constraints and Reporting

## Project Goal

Build a trusted relational database for a SaaS training platform.

The focus is not only storing data, but protecting relationships with primary keys, foreign keys, and constraints, then turning that model into manager-ready reports with JOINs.

---

## Business Scenario

Companies buy subscription plans. Users belong to companies. Payments are made against subscriptions. Support tickets are opened by users.

Management needs a normalized model before moving this logic into Databricks and larger data pipelines.

A flat table would repeat company names, user details, plan prices, and payment status many times. Separating entities and reconnecting them with foreign keys keeps meaning and trust.

---

## Tables Created and What Each Represents

| Table | Represents |
|---|---|
| companies | Customer organizations buying SaaS plans |
| users | People who belong to a company |
| plans | Subscription products (price and max users) |
| subscriptions | A company linked to a plan over time |
| payments | Money collected (or attempted) for a subscription |
| support_tickets | Issues opened by platform users |
| features | Product capabilities (advanced challenge) |
| subscription_features | Bridge table for subscription ↔ feature many-to-many |

---

## Primary Keys and Why They Were Selected

Every table uses an `INTEGER PRIMARY KEY AUTOINCREMENT` column:

- `company_id`, `user_id`, `plan_id`, `subscription_id`
- `payment_id`, `ticket_id`, `feature_id`, `subscription_feature_id`

AUTOINCREMENT IDs give each row a stable unique identity without manual ID management.

---

## Foreign Keys and What Relationships They Protect

- `users.company_id` → `companies.company_id`
- `subscriptions.company_id` → `companies.company_id`
- `subscriptions.plan_id` → `plans.plan_id`
- `payments.subscription_id` → `subscriptions.subscription_id`
- `support_tickets.user_id` → `users.user_id`
- `subscription_features.subscription_id` → `subscriptions.subscription_id`
- `subscription_features.feature_id` → `features.feature_id`

Foreign keys reject orphan rows. Example: a user cannot belong to company 999 if that company does not exist.

---

## Constraints Used and Why They Matter

| Constraint | Purpose |
|---|---|
| PRIMARY KEY + AUTOINCREMENT | Unique identity for every row |
| FOREIGN KEY | Protect parent-child relationships |
| UNIQUE | One company name, one email, one plan name |
| NOT NULL | Required business fields cannot be empty |
| CHECK | Valid statuses, priorities, positive prices/amounts, is_active 0/1 |
| UNIQUE (subscription_id, feature_id) | Same subscription-feature pair cannot be inserted twice |

`PRAGMA foreign_keys = ON;` is required in SQLite so foreign keys are actually enforced.

---

## Relationships

### One-to-many

- One company → many users
- One company → many subscriptions
- One plan → many subscriptions
- One subscription → many payments
- One user → many support tickets

### Many-to-many (bridge)

- One subscription can include many features
- One feature can belong to many subscriptions
- Modeled with `subscription_features`

---

## How to Run

Run files in this order using SQLite:

```bash
sqlite3 saas_platform.db < schema.sql
sqlite3 saas_platform.db < seed_data.sql
sqlite3 saas_platform.db < relationship_queries.sql
sqlite3 saas_platform.db < business_reports.sql
```

Constraint tests (expected to fail — that is the point):

```bash
sqlite3 saas_platform.db < constraint_tests.sql
```

---

## Examples of Invalid Data Rejected

| Invalid insert | Why it fails |
|---|---|
| User with company_id = 999 | Foreign key to companies |
| Subscription with plan_id = 999 | Foreign key to plans |
| Duplicate email | UNIQUE on users.email |
| Negative monthly_price | CHECK monthly_price > 0 |
| Payment amount 0 or negative | CHECK amount > 0 |
| Priority = 'urgent' | CHECK allowed priorities |
| Status = 'trial' | CHECK allowed subscription statuses |
| payment_status = 'refunded' | CHECK allowed payment statuses |
| Duplicate subscription-feature pair | UNIQUE bridge constraint |

---

## Most Important JOIN Queries

1. Users with company names (INNER JOIN)
2. Payments with company, plan, and subscription status
3. Support tickets with user and company details
4. Companies and users with LEFT JOIN (keeps companies even without users)
5. Users with no tickets / subscriptions with no payments (LEFT JOIN + IS NULL)
6. Active subscriptions with pending or failed payments
7. Company features from active subscriptions (many-to-many bridge)

---

## Business Insights from Reports

- Paid revenue can be rolled up by company and by plan.
- Enterprise plan drives the highest paid revenue in the sample data.
- Some active subscriptions still have pending payments — finance risk.
- Nova Logistics has users and an active subscription but no support tickets yet.
- Ticket volume is highest for companies with more active users.
- The executive summary combines company, plan mix, paid revenue, tickets, and active subscriptions in one view.

---

## Screenshots

Screenshots are in the `screenshots/` folder:

| File | What it shows |
|---|---|
| `01_schema_success.png` | schema.sql running successfully |
| `02_seed_success.png` | seed_data.sql running successfully |
| `03_fk_error_invalid_company.png` | Foreign key error (invalid company_id) |
| `04_constraint_errors.png` | UNIQUE / CHECK constraint failures |
| `05_users_with_company.png` | Users with company names (INNER JOIN) |
| `06_payments_company_plan.png` | Payments with company and plan |
| `07_left_join_companies_users.png` | LEFT JOIN companies and users |
| `08_revenue_by_company.png` | Paid revenue by company report |
| `09_folder_structure.png` | GitHub / project folder structure |

---

## What I Can Explain Live

- Why each table exists and why a flat table is weaker
- Every primary key and foreign key in the model
- How UNIQUE / NOT NULL / CHECK protect data quality
- Why invalid inserts must be rejected
- Difference between INNER JOIN and LEFT JOIN
- Why `subscription_features` is a bridge table
- Top business insight from the revenue and risk reports

---

## What I Would Improve Next

- Soft-delete and audit columns for subscriptions and payments
- Automated data quality checks in a Python / Databricks pipeline
- Dashboards built on top of the executive summary query
- Historical plan pricing changes without breaking past payment reports
