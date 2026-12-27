--SELECT Data to check for all columns and rows--

SELECT *
FROM market.supermarket_sales;

---LET'S DO SOME DATA CLEANING---

 ---Checking for Null or missing values-- 
SELECT
  SUM(CASE WHEN invoice_id IS NULL THEN 1 ELSE 0 END) AS invoice_id_null,
  SUM(CASE WHEN branch IS NULL THEN 1 ELSE 0 END) AS branch_null,
  SUM(CASE WHEN city IS NULL THEN 1 ELSE 0 END) AS city_null,
  SUM(CASE WHEN customer_type IS NULL THEN 1 ELSE 0 END) AS customer_type_null,
  SUM(CASE WHEN gender IS NULL THEN 1 ELSE 0 END) AS gender_null,
  SUM(CASE WHEN product_line IS NULL THEN 1 ELSE 0 END) AS product_line_null,
  SUM(CASE WHEN unit_price IS NULL THEN 1 ELSE 0 END) AS unit_price_null,
  SUM(CASE WHEN quantity IS NULL THEN 1 ELSE 0 END) AS quantity_null,
  SUM(CASE WHEN tax_5_percent IS NULL THEN 1 ELSE 0 END) AS tax_null,
  SUM(CASE WHEN total IS NULL THEN 1 ELSE 0 END) AS total_null,
  SUM(CASE WHEN sale_date IS NULL THEN 1 ELSE 0 END) AS date_null,
  SUM(CASE WHEN sale_time IS NULL THEN 1 ELSE 0 END) AS time_null,
  SUM(CASE WHEN payment IS NULL THEN 1 ELSE 0 END) AS payment_null,
  SUM(CASE WHEN cogs IS NULL THEN 1 ELSE 0 END) AS cogs_null,
  SUM(CASE WHEN gross_margin_percentage IS NULL THEN 1 ELSE 0 END) AS gmp_null,
  SUM(CASE WHEN gross_income IS NULL THEN 1 ELSE 0 END) AS gross_income_null,
  SUM(CASE WHEN rating IS NULL THEN 1 ELSE 0 END) AS rating_null
FROM market.supermarket_sales;

--Check for duplicate values in the invoiceID(PK)--

SELECT
    invoice_id,
    COUNT(*) AS duplicate_count
FROM market.supermarket_sales
GROUP BY invoice_id
HAVING COUNT(*) > 1;

/* Lets check the six numerical columns, this identifies transactions where the quantity is zero or negative,
this is important because it could indicate data-entry or processing problems */

SELECT
    COUNT(*) FILTER (
        WHERE unit_price <= 0
    ) AS invalid_unit_prices,

    COUNT(*) FILTER (
        WHERE quantity <= 0
    ) AS invalid_quantities,

    COUNT(*) FILTER (
        WHERE total <= 0
    ) AS invalid_totals,

    COUNT(*) FILTER (
        WHERE tax_5_percent < 0
    ) AS negative_tax,

    COUNT(*) FILTER (
        WHERE gross_income < 0
    ) AS negative_gross_income,

    COUNT(*) FILTER (
        WHERE rating < 0 OR rating > 10
    ) AS invalid_ratings

FROM market.supermarket_sales;

--Let's check for invalide or unexpected dates--

SELECT
    MIN(sale_date) AS earliest_sale,
    MAX(sale_date) AS latest_sale,
    COUNT(*) FILTER (
        WHERE sale_date IS NULL
    ) AS missing_dates,
    COUNT(*) FILTER (
        WHERE sale_time IS NULL
    ) AS missing_times
FROM market.supermarket_sales;

---Let's look for unexpected category names, spelling errors, or unusual values---.

SELECT
    'Branch' AS column_name,
    branch AS category,
    COUNT(*) AS record_count
FROM market.supermarket_sales
GROUP BY branch

UNION ALL

SELECT
    'City',
    city,
    COUNT(*)
FROM market.supermarket_sales
GROUP BY city

UNION ALL

SELECT
    'Customer Type',
    customer_type,
    COUNT(*)
FROM market.supermarket_sales
GROUP BY customer_type

UNION ALL

SELECT
    'Gender',
    gender,
    COUNT(*)
FROM market.supermarket_sales
GROUP BY gender

UNION ALL

SELECT
    'Product Line',
    product_line,
    COUNT(*)
FROM market.supermarket_sales
GROUP BY product_line

UNION ALL

SELECT
    'Payment',
    payment,
    COUNT(*)
FROM market.supermarket_sales
GROUP BY payment

ORDER BY column_name, category;

--Let's make sure each branch is associated with only one city.--
SELECT
    branch,
    COUNT(DISTINCT city) AS city_count,
    STRING_AGG(DISTINCT city, ', ') AS cities
FROM market.supermarket_sales
GROUP BY branch
ORDER BY branch;

