# Day 15 - Data Quality Notes
## Part 1: Understand the Data Model Before Writing SQL

### What does each table represent in the business?

| Table | Business meaning |
|---|---|
| companies | Customer organizations that buy SaaS subscription plans |
| users | People who belong to a company and use the platform |
| plans | Catalog of subscription products (price and user limits) |
| subscriptions | A company's purchase of a plan for a period of time |
| payments | Money movements linked to a subscription |
| support_tickets | Issues opened by users who need help |
| features | Product capabilities that can be included in plans/subscriptions |
| subscription_features | Bridge linking subscriptions to many features (many-to-many) |

### Which column should be the primary key in each table?

- companies → `company_id`
- users → `user_id`
- plans → `plan_id`
- subscriptions → `subscription_id`
- payments → `payment_id`
- support_tickets → `ticket_id`
- features → `feature_id`
- subscription_features → `subscription_feature_id` (plus UNIQUE on subscription_id + feature_id)

Each PK is an INTEGER AUTOINCREMENT so the database generates unique IDs automatically.

### Which columns should be foreign keys?

- users.company_id → companies.company_id
- subscriptions.company_id → companies.company_id
- subscriptions.plan_id → plans.plan_id
- payments.subscription_id → subscriptions.subscription_id
- support_tickets.user_id → users.user_id
- subscription_features.subscription_id → subscriptions.subscription_id
- subscription_features.feature_id → features.feature_id

### Which fields must be NOT NULL?

Fields that break business meaning if empty:
- company_name, city, industry
- users: company_id, full_name, email, role, is_active
- plans: plan_name, monthly_price, max_users
- subscriptions: company_id, plan_id, start_date, status
- payments: subscription_id, payment_date, amount, payment_status
- support_tickets: user_id, issue_type, priority, status, created_date
- features: feature_name
- subscription_features: subscription_id, feature_id

### Which values should be protected with CHECK constraints?

- city and industry must not be empty strings
- is_active must be 0 or 1
- monthly_price > 0 and max_users > 0
- subscription status IN ('active', 'paused', 'cancelled')
- payment amount > 0
- payment_status IN ('paid', 'pending', 'failed')
- ticket priority IN ('low', 'medium', 'high', 'critical')
- ticket status IN ('open', 'in_progress', 'resolved', 'closed')

### Which relationships are one-to-many?

- One company → many users
- One company → many subscriptions
- One plan → many subscriptions
- One subscription → many payments
- One user → many support tickets
- One subscription → many subscription_features rows
- One feature → many subscription_features rows

### Which relationship uses a bridge table?

Many-to-many between subscriptions and features is modeled with `subscription_features`.

One subscription can include many features, and one feature can belong to many subscriptions.

### What kind of invalid data should the database reject?

- Users or subscriptions pointing to a company/plan that does not exist
- Duplicate company names, emails, or plan names
- Negative or zero prices and payment amounts
- Invalid status/priority values
- is_active values other than 0 or 1
- Duplicate subscription–feature pairs
- Empty city or industry values
