-- Day 15 - Constraint tests
-- Each block intentionally tries invalid data.
-- Run after schema.sql and seed_data.sql with PRAGMA foreign_keys = ON.
-- Expected result: every insert below should FAIL.

PRAGMA foreign_keys = ON;


-- ============================================================
-- 1) User with a company_id that does not exist
-- Should fail: FOREIGN KEY (company_id) references companies
-- ============================================================
INSERT INTO users (company_id, full_name, email, role, is_active)
VALUES (999, 'Ghost User', 'ghost@test.com', 'analyst', 1);


-- ============================================================
-- 2) Subscription with a plan_id that does not exist
-- Should fail: FOREIGN KEY (plan_id) references plans
-- ============================================================
INSERT INTO subscriptions (company_id, plan_id, start_date, status)
VALUES (1, 999, '2026-07-01', 'active');


-- ============================================================
-- 3) Duplicate user email
-- Should fail: UNIQUE constraint on users.email
-- ============================================================
INSERT INTO users (company_id, full_name, email, role, is_active)
VALUES (1, 'Copy User', 'rijon.tahiri@unitysoft.com', 'analyst', 1);


-- ============================================================
-- 4) Plan with a negative monthly_price
-- Should fail: CHECK (monthly_price > 0)
-- ============================================================
INSERT INTO plans (plan_name, monthly_price, max_users)
VALUES ('Broken Plan', -10.00, 5);


-- ============================================================
-- 5) Payment with amount = 0
-- Should fail: CHECK (amount > 0)
-- ============================================================
INSERT INTO payments (subscription_id, payment_date, amount, payment_status)
VALUES (1, '2026-07-01', 0, 'paid');


-- ============================================================
-- 5b) Payment with negative amount
-- Should fail: CHECK (amount > 0)
-- ============================================================
INSERT INTO payments (subscription_id, payment_date, amount, payment_status)
VALUES (1, '2026-07-01', -50.00, 'paid');


-- ============================================================
-- 6) Support ticket with an invalid priority
-- Should fail: CHECK priority IN ('low','medium','high','critical')
-- ============================================================
INSERT INTO support_tickets (user_id, issue_type, priority, status, created_date)
VALUES (1, 'login_issue', 'urgent', 'open', '2026-07-01');


-- ============================================================
-- 7) Subscription with an invalid status
-- Should fail: CHECK status IN ('active','paused','cancelled')
-- ============================================================
INSERT INTO subscriptions (company_id, plan_id, start_date, status)
VALUES (1, 1, '2026-07-01', 'trial');


-- ============================================================
-- 8) Payment with an invalid payment_status
-- Should fail: CHECK payment_status IN ('paid','pending','failed')
-- ============================================================
INSERT INTO payments (subscription_id, payment_date, amount, payment_status)
VALUES (1, '2026-07-01', 100.00, 'refunded');


-- ============================================================
-- Extra: duplicate subscription-feature pair (bridge UNIQUE)
-- Should fail: UNIQUE (subscription_id, feature_id)
-- ============================================================
INSERT INTO subscription_features (subscription_id, feature_id)
VALUES (1, 1);
