CREATE DATABASE banking_liquidity_project;
USE banking_liquidity_project;

SELECT TOP 10 *
FROM money_rates;


SELECT TOP 10
    start_year,
    value AS bank_rate
FROM money_rates
WHERE metric_name = 'Bank_Rate'
ORDER BY value DESC;

SELECT
    bank_class,
    ROUND(AVG(cdr_value), 2) AS avg_cash_deposit_ratio
FROM cdr_bank_class
GROUP BY bank_class
ORDER BY avg_cash_deposit_ratio DESC;

SELECT
    start_year,
    ROUND(AVG(cdr_value), 2) AS avg_cdr
FROM cdr_bank_class
GROUP BY start_year
ORDER BY start_year;

SELECT
    statement_type,
    COUNT(*) AS metric_count
FROM rbi_banking_dept
GROUP BY statement_type;

SELECT TOP 10
    metric_name,
    start_year,
    value
FROM rbi_banking_dept
ORDER BY value DESC;

SELECT
    m.start_year,
    m.value AS bank_rate,
    ROUND(AVG(c.cdr_value), 2) AS avg_cash_deposit_ratio
FROM money_rates m
INNER JOIN cdr_bank_class c
    ON m.start_year = c.start_year
WHERE m.metric_name = 'Bank_Rate'
GROUP BY m.start_year, m.value
ORDER BY m.start_year;

SELECT
    m.start_year,
    m.value AS bank_rate,
    ROUND(AVG(c.cdr_value), 2) AS avg_cdr
FROM money_rates m
LEFT JOIN cdr_bank_class c
    ON m.start_year = c.start_year
WHERE m.metric_name = 'Bank_Rate'
GROUP BY m.start_year, m.value
ORDER BY m.start_year;

SELECT TOP 20
    b.start_year,
    b.metric_name,
    b.value AS banking_value,
    m.value AS bank_rate
FROM rbi_banking_dept b
INNER JOIN money_rates m
    ON b.start_year = m.start_year
WHERE m.metric_name = 'Bank_Rate'
ORDER BY b.value DESC;

SELECT
    c.bank_class,
    ROUND(AVG(c.cdr_value), 2) AS avg_cdr,
    ROUND(AVG(m.value), 2) AS avg_bank_rate
FROM cdr_bank_class c
INNER JOIN money_rates m
    ON c.start_year = m.start_year
WHERE m.metric_name = 'Bank_Rate'
GROUP BY c.bank_class
ORDER BY avg_cdr DESC;