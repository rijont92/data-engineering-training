-- Day 15 - Business reports (manager-ready)
-- Every query has a short comment and ends with a semicolon.
PRAGMA foreign_keys = ON;


-- 10. Total paid revenue from payments where payment_status = paid
SELECT
    ROUND(SUM(amount), 2) AS total_paid_revenue
FROM payments
WHERE payment_status = 'paid';


-- 11. Paid revenue by company
SELECT
    c.company_name,
    ROUND(SUM(pay.amount), 2) AS paid_revenue
FROM payments pay
INNER JOIN subscriptions s
    ON pay.subscription_id = s.subscription_id
INNER JOIN companies c
    ON s.company_id = c.company_id
WHERE pay.payment_status = 'paid'
GROUP BY c.company_id, c.company_name
ORDER BY paid_revenue DESC;


-- 12. Paid revenue by plan
SELECT
    p.plan_name,
    ROUND(SUM(pay.amount), 2) AS paid_revenue
FROM payments pay
INNER JOIN subscriptions s
    ON pay.subscription_id = s.subscription_id
INNER JOIN plans p
    ON s.plan_id = p.plan_id
WHERE pay.payment_status = 'paid'
GROUP BY p.plan_id, p.plan_name
ORDER BY paid_revenue DESC;


-- 13. Number of active subscriptions by plan
SELECT
    p.plan_name,
    COUNT(s.subscription_id) AS active_subscriptions
FROM plans p
LEFT JOIN subscriptions s
    ON p.plan_id = s.plan_id
   AND s.status = 'active'
GROUP BY p.plan_id, p.plan_name
ORDER BY active_subscriptions DESC;


-- 14. Number of users by company
SELECT
    c.company_name,
    COUNT(u.user_id) AS user_count
FROM companies c
LEFT JOIN users u
    ON c.company_id = u.company_id
GROUP BY c.company_id, c.company_name
ORDER BY user_count DESC;


-- 15. Support tickets by company
SELECT
    c.company_name,
    COUNT(t.ticket_id) AS ticket_count
FROM companies c
LEFT JOIN users u
    ON c.company_id = u.company_id
LEFT JOIN support_tickets t
    ON u.user_id = t.user_id
GROUP BY c.company_id, c.company_name
ORDER BY ticket_count DESC;


-- 16. Open support tickets by priority
SELECT
    t.priority,
    COUNT(t.ticket_id) AS open_ticket_count
FROM support_tickets t
WHERE t.status = 'open'
GROUP BY t.priority
ORDER BY
    CASE t.priority
        WHEN 'critical' THEN 1
        WHEN 'high' THEN 2
        WHEN 'medium' THEN 3
        WHEN 'low' THEN 4
    END;


-- 17. Companies with active subscriptions but unpaid/pending payments
SELECT DISTINCT
    c.company_name,
    p.plan_name,
    s.subscription_id,
    pay.payment_id,
    pay.amount,
    pay.payment_status
FROM companies c
INNER JOIN subscriptions s
    ON c.company_id = s.company_id
INNER JOIN plans p
    ON s.plan_id = p.plan_id
INNER JOIN payments pay
    ON s.subscription_id = pay.subscription_id
WHERE s.status = 'active'
  AND pay.payment_status IN ('pending', 'failed')
ORDER BY c.company_name;


-- 18. Top 5 companies by paid revenue
SELECT
    c.company_name,
    ROUND(SUM(pay.amount), 2) AS paid_revenue
FROM payments pay
INNER JOIN subscriptions s
    ON pay.subscription_id = s.subscription_id
INNER JOIN companies c
    ON s.company_id = c.company_id
WHERE pay.payment_status = 'paid'
GROUP BY c.company_id, c.company_name
ORDER BY paid_revenue DESC
LIMIT 5;


-- 19. Average payment amount by plan
SELECT
    p.plan_name,
    ROUND(AVG(pay.amount), 2) AS avg_payment_amount,
    COUNT(pay.payment_id) AS payment_count
FROM plans p
INNER JOIN subscriptions s
    ON p.plan_id = s.plan_id
INNER JOIN payments pay
    ON s.subscription_id = pay.subscription_id
GROUP BY p.plan_id, p.plan_name
ORDER BY avg_payment_amount DESC;


-- 20. Companies with the highest number of support tickets
SELECT
    c.company_name,
    COUNT(t.ticket_id) AS ticket_count
FROM companies c
LEFT JOIN users u
    ON c.company_id = u.company_id
LEFT JOIN support_tickets t
    ON u.user_id = t.user_id
GROUP BY c.company_id, c.company_name
HAVING COUNT(t.ticket_id) > 0
ORDER BY ticket_count DESC;


-- 21. Executive summary: company, plan, revenue and ticket count
SELECT
    c.company_name,
    COALESCE(GROUP_CONCAT(DISTINCT p.plan_name), 'No plan') AS plans,
    ROUND(COALESCE(SUM(
        CASE WHEN pay.payment_status = 'paid' THEN pay.amount ELSE 0 END
    ), 0), 2) AS paid_revenue,
    (
        SELECT COUNT(t2.ticket_id)
        FROM users u2
        LEFT JOIN support_tickets t2
            ON u2.user_id = t2.user_id
        WHERE u2.company_id = c.company_id
    ) AS ticket_count,
    COUNT(DISTINCT CASE WHEN s.status = 'active' THEN s.subscription_id END)
        AS active_subscriptions
FROM companies c
LEFT JOIN subscriptions s
    ON c.company_id = s.company_id
LEFT JOIN plans p
    ON s.plan_id = p.plan_id
LEFT JOIN payments pay
    ON s.subscription_id = pay.subscription_id
GROUP BY c.company_id, c.company_name
ORDER BY paid_revenue DESC;
