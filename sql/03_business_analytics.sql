-- =====================================================
-- Project Atlas
-- Phase 4: Business Analytics
-- =====================================================

-- =====================================================
-- Exercise 1: Customer Overview
-- Business question:
-- Who are our customers, and how are they categorized?
-- =====================================================

SELECT
    customer_id,
    company_name,
    industry,
    region,
    segment
FROM customers;

-- =====================================================
-- Exercise 2 — Enterprise Customers
-- Business Question
-- How many Enterprise customers do we currently have?
-- =====================================================

SELECT
    COUNT(*) AS enterprise_customers
FROM customers
WHERE segment = 'Enterprise';