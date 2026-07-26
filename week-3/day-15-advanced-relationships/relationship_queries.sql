-- Day 15 - Relationship queries
-- Prove that tables are connected correctly with JOINs
PRAGMA foreign_keys = ON;


-- 1. Show users together with their company name
SELECT
    u.user_id,
    u.full_name,
    u.email,
    u.role,
    u.is_active,
    c.company_name,
    c.city
FROM users u
INNER JOIN companies c
    ON u.company_id = c.company_id
ORDER BY c.company_name, u.full_name;


-- 2. Show subscriptions together with company name and plan name
SELECT
    s.subscription_id,
    c.company_name,
    p.plan_name,
    p.monthly_price,
    s.start_date,
    s.status
FROM subscriptions s
INNER JOIN companies c
    ON s.company_id = c.company_id
INNER JOIN plans p
    ON s.plan_id = p.plan_id
ORDER BY c.company_name, s.start_date;


-- 3. Show payments together with company name, plan name and subscription status
SELECT
    pay.payment_id,
    c.company_name,
    p.plan_name,
    s.status AS subscription_status,
    pay.payment_date,
    pay.amount,
    pay.payment_status
FROM payments pay
INNER JOIN subscriptions s
    ON pay.subscription_id = s.subscription_id
INNER JOIN companies c
    ON s.company_id = c.company_id
INNER JOIN plans p
    ON s.plan_id = p.plan_id
ORDER BY pay.payment_date;


-- 4. Show support tickets together with user name, user email and company name
SELECT
    t.ticket_id,
    u.full_name AS user_name,
    u.email AS user_email,
    c.company_name,
    t.issue_type,
    t.priority,
    t.status,
    t.created_date
FROM support_tickets t
INNER JOIN users u
    ON t.user_id = u.user_id
INNER JOIN companies c
    ON u.company_id = c.company_id
ORDER BY t.created_date;


-- 5. Show all companies and their users using LEFT JOIN
SELECT
    c.company_id,
    c.company_name,
    u.user_id,
    u.full_name,
    u.email,
    u.role
FROM companies c
LEFT JOIN users u
    ON c.company_id = u.company_id
ORDER BY c.company_name, u.full_name;


-- 6. Show companies that currently have no users
SELECT
    c.company_id,
    c.company_name,
    c.city,
    c.industry
FROM companies c
LEFT JOIN users u
    ON c.company_id = u.company_id
WHERE u.user_id IS NULL;


-- 7. Show users that have not opened any support tickets
SELECT
    u.user_id,
    u.full_name,
    u.email,
    c.company_name
FROM users u
INNER JOIN companies c
    ON u.company_id = c.company_id
LEFT JOIN support_tickets t
    ON u.user_id = t.user_id
WHERE t.ticket_id IS NULL
ORDER BY c.company_name, u.full_name;


-- 8. Show subscriptions that have no payments yet
SELECT
    s.subscription_id,
    c.company_name,
    p.plan_name,
    s.start_date,
    s.status
FROM subscriptions s
INNER JOIN companies c
    ON s.company_id = c.company_id
INNER JOIN plans p
    ON s.plan_id = p.plan_id
LEFT JOIN payments pay
    ON s.subscription_id = pay.subscription_id
WHERE pay.payment_id IS NULL;


-- 9. Show active subscriptions with pending or failed payments
SELECT
    s.subscription_id,
    c.company_name,
    p.plan_name,
    s.status AS subscription_status,
    pay.payment_id,
    pay.payment_date,
    pay.amount,
    pay.payment_status
FROM subscriptions s
INNER JOIN companies c
    ON s.company_id = c.company_id
INNER JOIN plans p
    ON s.plan_id = p.plan_id
INNER JOIN payments pay
    ON s.subscription_id = pay.subscription_id
WHERE s.status = 'active'
  AND pay.payment_status IN ('pending', 'failed')
ORDER BY c.company_name, pay.payment_date;


-- ============================================================
-- Advanced challenge: many-to-many bridge queries
-- ============================================================

-- A) Features included in each subscription
SELECT
    s.subscription_id,
    c.company_name,
    p.plan_name,
    s.status,
    f.feature_name
FROM subscriptions s
INNER JOIN companies c
    ON s.company_id = c.company_id
INNER JOIN plans p
    ON s.plan_id = p.plan_id
INNER JOIN subscription_features sf
    ON s.subscription_id = sf.subscription_id
INNER JOIN features f
    ON sf.feature_id = f.feature_id
ORDER BY c.company_name, f.feature_name;


-- B) Each company and the features included in its active subscription(s)
SELECT DISTINCT
    c.company_name,
    p.plan_name,
    f.feature_name
FROM companies c
INNER JOIN subscriptions s
    ON c.company_id = s.company_id
INNER JOIN plans p
    ON s.plan_id = p.plan_id
INNER JOIN subscription_features sf
    ON s.subscription_id = sf.subscription_id
INNER JOIN features f
    ON sf.feature_id = f.feature_id
WHERE s.status = 'active'
ORDER BY c.company_name, f.feature_name;


-- C) Features shared across more than one subscription
SELECT
    f.feature_name,
    COUNT(DISTINCT sf.subscription_id) AS subscription_count
FROM features f
INNER JOIN subscription_features sf
    ON f.feature_id = sf.feature_id
GROUP BY f.feature_id, f.feature_name
HAVING COUNT(DISTINCT sf.subscription_id) > 1
ORDER BY subscription_count DESC, f.feature_name;
