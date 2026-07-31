-- =====================================================
-- Project Atlas
-- Phase 3: Data Integration and Validation
-- =====================================================

-- CSV import order:
-- 1. customers.csv
-- 2. subscriptions.csv
-- 3. monthly_usage.csv
-- 4. support_tickets.csv

-- =====================================================
-- Validate row counts
-- =====================================================

SELECT
    'customers' AS table_name,
    COUNT(*) AS row_count
FROM customers

UNION ALL

SELECT
    'subscriptions',
    COUNT(*)
FROM subscriptions

UNION ALL

SELECT
    'monthly_usage',
    COUNT(*)
FROM monthly_usage

UNION ALL

SELECT
    'support_tickets',
    COUNT(*)
FROM support_tickets;

-- Expected results:
-- customers          250
-- subscriptions      250
-- monthly_usage     3000
-- support_tickets   2130

-- =====================================================
-- Inspect sample records
-- =====================================================

SELECT *
FROM customers
LIMIT 10;

SELECT *
FROM subscriptions
LIMIT 10;

SELECT *
FROM monthly_usage
LIMIT 10;

SELECT *
FROM support_tickets
LIMIT 10;

-- =====================================================
-- Check for duplicate primary keys
-- Each query should return zero rows.
-- =====================================================

SELECT
    customer_id,
    COUNT(*) AS record_count
FROM customers
GROUP BY customer_id
HAVING COUNT(*) > 1;

SELECT
    subscription_id,
    COUNT(*) AS record_count
FROM subscriptions
GROUP BY subscription_id
HAVING COUNT(*) > 1;

SELECT
    usage_id,
    COUNT(*) AS record_count
FROM monthly_usage
GROUP BY usage_id
HAVING COUNT(*) > 1;

SELECT
    ticket_id,
    COUNT(*) AS record_count
FROM support_tickets
GROUP BY ticket_id
HAVING COUNT(*) > 1;