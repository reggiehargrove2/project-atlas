-- =====================================================
-- Project Atlas
-- Phase 2: Relational Database Design
-- =====================================================

-- IMPORTANT:
-- These CREATE TABLE statements have already been executed.
-- Do not rerun them while the tables exist.

-- =====================================================
-- Customers
-- One record per customer account.
-- =====================================================

CREATE TABLE customers (
    customer_id INTEGER PRIMARY KEY,
    company_name VARCHAR(150) NOT NULL,
    industry VARCHAR(100),
    region VARCHAR(50),
    segment VARCHAR(50),
    onboarding_date DATE,
    account_status VARCHAR(30),
    customer_sentiment_score INTEGER,
    churn_date DATE
);

-- =====================================================
-- Subscriptions
-- Stores subscription and contract information.
-- =====================================================

CREATE TABLE subscriptions (
    subscription_id INTEGER PRIMARY KEY,
    customer_id INTEGER NOT NULL,
    plan_name VARCHAR(50),
    annual_contract_value NUMERIC(12, 2),
    contract_term_months INTEGER,
    seats_purchased INTEGER,
    renewal_date DATE,
    auto_renew BOOLEAN,
    payment_status VARCHAR(30),

    CONSTRAINT fk_subscription_customer
        FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
);

-- =====================================================
-- Monthly Usage
-- Stores one product-usage record per customer per month.
-- =====================================================

CREATE TABLE monthly_usage (
    usage_id INTEGER PRIMARY KEY,
    customer_id INTEGER NOT NULL,
    usage_month DATE,
    monthly_active_users INTEGER,
    login_count INTEGER,
    core_feature_actions INTEGER,
    feature_adoption_pct INTEGER,
    platform_uptime_pct NUMERIC(5, 3),

    CONSTRAINT fk_usage_customer
        FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
);

-- =====================================================
-- Support Tickets
-- Stores individual customer support interactions.
-- =====================================================

CREATE TABLE support_tickets (
    ticket_id INTEGER PRIMARY KEY,
    customer_id INTEGER NOT NULL,
    created_at TIMESTAMP,
    category VARCHAR(50),
    priority VARCHAR(20),
    resolution_hours NUMERIC(8, 1),
    reopened BOOLEAN,
    customer_satisfaction_score NUMERIC(2, 1),

    CONSTRAINT fk_ticket_customer
        FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
);