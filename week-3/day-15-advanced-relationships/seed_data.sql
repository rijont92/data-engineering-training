-- Day 15 - Seed data for SaaS training platform
-- Do not insert primary key IDs manually; AUTOINCREMENT creates them.
PRAGMA foreign_keys = ON;


-- 6 companies (company 6 has users but no support tickets for LEFT JOIN tests)
INSERT INTO companies (company_name, city, industry) VALUES
('Unity Soft Solutions', 'Prishtina', 'Technology'),
('Agilyti Analytics', 'Prishtina', 'Data Analytics'),
('Balkan Retail Group', 'Prizren', 'Retail'),
('Green Energy Kosovo', 'Peja', 'Energy'),
('HealthFirst Clinics', 'Ferizaj', 'Healthcare'),
('Nova Logistics', 'Gjilan', 'Logistics');

SELECT * FROM companies;


-- 14 users across companies (some companies have multiple users)
INSERT INTO users (company_id, full_name, email, role, is_active) VALUES
(1, 'Rijon Tahiri', 'rijon.tahiri@unitysoft.com', 'admin', 1),
(1, 'Ardit Krasniqi', 'ardit.krasniqi@unitysoft.com', 'manager', 1),
(1, 'Elira Berisha', 'elira.berisha@unitysoft.com', 'analyst', 1),
(2, 'Dren Gashi', 'dren.gashi@agilyti.com', 'admin', 1),
(2, 'Sara Hoxha', 'sara.hoxha@agilyti.com', 'data_engineer', 1),
(2, 'Luan Mustafa', 'luan.mustafa@agilyti.com', 'analyst', 1),
(3, 'Era Shala', 'era.shala@balkanretail.com', 'admin', 1),
(3, 'Blerim Rexha', 'blerim.rexha@balkanretail.com', 'manager', 1),
(4, 'Fjolla Krasniqi', 'fjolla.krasniqi@greenenergy.com', 'admin', 1),
(4, 'Mentor Hoxha', 'mentor.hoxha@greenenergy.com', 'operator', 0),
(5, 'Arta Berisha', 'arta.berisha@healthfirst.com', 'admin', 1),
(5, 'Valon Gashi', 'valon.gashi@healthfirst.com', 'support', 1),
(6, 'Donika Shala', 'donika.shala@novalogistics.com', 'admin', 1),
(6, 'Flamur Rexhepi', 'flamur.rexhepi@novalogistics.com', 'manager', 1);

SELECT * FROM users;


INSERT INTO plans (plan_name, monthly_price, max_users) VALUES
('Starter', 49.00, 5),
('Professional', 149.00, 25),
('Enterprise', 399.00, 100);

SELECT * FROM plans;


-- 7 subscriptions: mix of active / paused / cancelled
-- Subscription 7 (Nova Logistics) has no payments yet (for LEFT JOIN tests)
INSERT INTO subscriptions (company_id, plan_id, start_date, status) VALUES
(1, 3, '2026-01-01', 'active'),
(1, 2, '2025-06-01', 'paused'),
(2, 3, '2026-02-01', 'active'),
(3, 2, '2026-03-01', 'active'),
(4, 1, '2025-11-01', 'cancelled'),
(5, 2, '2026-04-01', 'active'),
(6, 1, '2026-05-01', 'active');

SELECT * FROM subscriptions;


-- 13 payments: paid / pending / failed
-- Active subscription 1 has a pending payment (required seed rule)
-- Subscription 7 intentionally has no payments
INSERT INTO payments (subscription_id, payment_date, amount, payment_status) VALUES
(1, '2026-01-05', 399.00, 'paid'),
(1, '2026-02-05', 399.00, 'paid'),
(1, '2026-03-05', 399.00, 'pending'),
(2, '2025-06-05', 149.00, 'paid'),
(2, '2025-07-05', 149.00, 'failed'),
(3, '2026-02-05', 399.00, 'paid'),
(3, '2026-03-05', 399.00, 'paid'),
(3, '2026-04-05', 399.00, 'pending'),
(4, '2026-03-05', 149.00, 'paid'),
(4, '2026-04-05', 149.00, 'paid'),
(5, '2025-11-05', 49.00, 'paid'),
(5, '2025-12-05', 49.00, 'failed'),
(6, '2026-04-05', 149.00, 'paid');

SELECT * FROM payments;


-- 13 support tickets
-- Users from companies 1-5 only; company 6 (Nova Logistics) has no tickets
-- Some users have more than one ticket
INSERT INTO support_tickets (user_id, issue_type, priority, status, created_date) VALUES
(1, 'login_issue', 'high', 'open', '2026-03-10'),
(1, 'billing_question', 'medium', 'resolved', '2026-03-12'),
(2, 'feature_request', 'low', 'open', '2026-03-15'),
(3, 'data_export', 'medium', 'in_progress', '2026-03-18'),
(4, 'login_issue', 'critical', 'open', '2026-03-20'),
(4, 'api_error', 'high', 'in_progress', '2026-03-22'),
(5, 'report_bug', 'medium', 'resolved', '2026-03-25'),
(6, 'permission_issue', 'high', 'open', '2026-03-28'),
(7, 'billing_question', 'low', 'closed', '2026-04-01'),
(8, 'integration_error', 'critical', 'open', '2026-04-03'),
(9, 'login_issue', 'medium', 'resolved', '2026-04-05'),
(11, 'data_quality', 'high', 'open', '2026-04-08'),
(12, 'feature_request', 'low', 'in_progress', '2026-04-10');

SELECT * FROM support_tickets;


-- Features catalog
INSERT INTO features (feature_name) VALUES
('Dashboard Analytics'),
('API Access'),
('SSO Authentication'),
('Advanced Reporting'),
('Priority Support'),
('Data Export');

SELECT * FROM features;


-- Bridge: which features belong to which subscriptions
INSERT INTO subscription_features (subscription_id, feature_id) VALUES
(1, 1), (1, 2), (1, 3), (1, 4), (1, 5), (1, 6),
(2, 1), (2, 4),
(3, 1), (3, 2), (3, 3), (3, 4), (3, 5), (3, 6),
(4, 1), (4, 2), (4, 4),
(5, 1),
(6, 1), (6, 2), (6, 4), (6, 6),
(7, 1), (7, 6);

SELECT * FROM subscription_features;
