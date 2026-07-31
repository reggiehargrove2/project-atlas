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