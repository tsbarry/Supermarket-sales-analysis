-- PROJECT: SUPERMARKET SALES ANALYSIS ---
/* PURPOSE: Explore supermarket sales data to identify business
performance trends, customer behavior, and opportunities
for improving revenue and profitability.*/

============================================================

--LET'S DO SOME EXPLORATORY DATA ANALYSIS--

1.-- What is the overall performance of the supermarket?--

SELECT
    COUNT(*) AS total_transactions,
    COUNT(DISTINCT invoice_id) AS unique_invoices,
    ROUND(SUM(total), 2) AS total_revenue,
    ROUND(AVG(total), 2) AS average_transaction_value,
    ROUND(MIN(total), 2) AS smallest_transaction,
    ROUND(MAX(total), 2) AS largest_transaction,
    ROUND(SUM(quantity), 0) AS units_sold,
    ROUND(SUM(gross_income), 2) AS total_gross_income
FROM market.supermarket_sales;

/* Overall supermarket performance   

1. The supermarket generated $322,966.75 in total revenue
   across 1,000 transactions.

2. The average transaction value was $322.97, meaning
   customers spent approximately $322.97 per transaction.

3. The largest transaction was $1,042.65, while the
   smallest transaction was $10.68.

4. A total of 5,510 units were sold during the
   reporting period of January to March 2019.

5. Total gross income was $15,379.37, representing
   approximately 4.76% of total revenue. */

============================================================

2.--Which supermarket branch generates the highest revenue?

SELECT
    branch, city,
    COUNT(invoice_id) AS total_transactions,
    ROUND(SUM(total), 2) AS total_revenue,
     ROUND(SUM(total) * 100.0 /
        SUM(SUM(total)) OVER (),2) AS revenue_percentage,
    ROUND(AVG(total), 2) AS average_transaction,
    ROUND(SUM(gross_income), 2) AS gross_income
FROM market.supermarket_sales
GROUP BY branch, city
ORDER BY total_revenue DESC;

/*  Branches performances and revenue 

1. HIGHEST REVENUE:
   Giza generated the highest revenue at $110,568.71,
   representing 34.24% of total revenue. 
   Alex and Cairo each contributing 32.88%. 

2. HIGHEST TRANSACTION VOLUME:
   Alex recorded the highest number of transactions
   with 340, followed by Cairo (332) and Giza (328).

3. AVERAGE TRANSACTION VALUE:
   Giza recorded the highest average transaction value
   at $337.10, suggesting higher customer spending
   per transaction compared with the other branches.

4. GROSS INCOME:
   Giza generated the highest gross income at $5,265.18.

5. REVENUE COMPARISON:
   Alex and Cairo generated nearly identical revenue,
   with a difference of only $2.70. */

============================================================

3.--Which product categories generate the most revenue?
SELECT
    product_line,
    COUNT(invoice_id) AS total_transactions,
    SUM(quantity) AS units_sold,
    ROUND(SUM(total), 2) AS total_revenue,
    ROUND(AVG(total), 2) AS average_transaction,
    ROUND(SUM(gross_income), 2) AS gross_income
FROM market.supermarket_sales
GROUP BY product_line
ORDER BY total_revenue DESC;

/* Product category performance and revenue.
1. HIGHEST REVENUE:
   Food and beverages generated the highest revenue
   at $56,144.84, followed by Sports and travel
   at $55,122.83.

2. MOST TRANSACTIONS:
   Fashion accessories recorded the highest number
   of transactions with 178.

3. MOST UNITS SOLD:
   Electronic accessories recorded the highest
   unit sales with 971 units.

4. HIGHEST AVERAGE TRANSACTION:
   Home and lifestyle had the highest average
   transaction value at $336.64.

5. HIGHEST GROSS INCOME:
   Food and beverages generated the highest gross
   income at $2,673.56.

6. LOWEST REVENUE:
   Health and beauty generated the lowest revenue
   at $49,193.74.*/

============================================================

4.--How do Member and Normal customers contribute to the supermarket performance?

SELECT
    customer_type,
    COUNT(invoice_id) AS total_transactions,
    SUM(quantity) AS units_sold,
    ROUND(SUM(total), 2) AS total_revenue,
    ROUND(AVG(total), 2) AS average_transaction,
    ROUND(SUM(gross_income), 2) AS gross_income
FROM market.supermarket_sales
GROUP BY customer_type
ORDER BY total_revenue DESC;

/* Customers contribution to revenue ans supermarket performance

1. REVENUE CONTRIBUTION:
   Member customers generated $189,694.76 or (58.7%) in revenue,
   compared with $133,271.99 or (41.3%) from Normal customers.

2. TRANSACTION VOLUME:
   Members accounted for 565 transactions, while
   Normal customers accounted for 435 transactions.

3. AVERAGE TRANSACTION VALUE:
   Members had an average transaction value of $335.74,
   compared with $306.37 for Normal customers.

4. UNITS SOLD:
   Members purchased 3,181 units, compared with
   2,329 units purchased by Normal customers.

5. GROSS INCOME:
   Members generated $9,033.08 in gross income,
   compared with $6,346.29 from Normal customers.*/

============================================================

5. --How do sales performance and purchasing behavior differ between Female and Male customers?

SELECT
    gender,
    COUNT(invoice_id) AS total_transactions,
    SUM(quantity) AS units_sold,
    ROUND(SUM(total), 2) AS total_revenue,
    ROUND(AVG(total), 2) AS average_transaction,
    ROUND(SUM(gross_income), 2) AS gross_income
FROM market.supermarket_sales
GROUP BY gender
ORDER BY total_revenue DESC;

/* Gender based sales analysis 

1. REVENUE CONTRIBUTION:
   Female customers generated $194,671.84 (60.3%) in revenue,
   compared with $128,294.91 (39.7%) from Male customers.

2. TRANSACTION VOLUME:
   Female customers completed 571 transactions,
   while Male customers completed 429 transactions.

3. AVERAGE TRANSACTION VALUE:
   Female customers had an average transaction value
   of $340.93, compared with $299.06 for Male customers.

4. UNITS SOLD:
   Female customers purchased 3,288 units,
   compared with 2,222 units for Male customers.

5. GROSS INCOME:
   Female customers generated $9,270.09 in gross
   income, compared with $6,109.28 from Male customers. */

============================================================

6. --Which payment methods are most commonly used, and which generate the most revenue?

SELECT
    payment,
    COUNT(invoice_id) AS total_transactions,
    SUM(quantity) AS units_sold,
    ROUND(SUM(total), 2) AS total_revenue,
    ROUND(
        SUM(total) * 100.0 /
        SUM(SUM(total)) OVER (),2
    ) AS revenue_percentage,
    ROUND(AVG(total), 2) AS average_transaction,
    ROUND(SUM(gross_income), 2) AS gross_income
FROM market.supermarket_sales
GROUP BY payment
ORDER BY total_revenue DESC;

/* payment methods that are frequently used and that generate the most revenue.

1. HIGHEST REVENUE:
   Cash generated the highest revenue at $112,206.57, 
   contributing 34.7% of total revenue followed by Ewallet $109,993.11 (34.06%)
   then credit card $100,767.07 (31.20%).

2. MOST TRANSACTIONS:
   Ewallet recorded the highest transaction volume
   with 345 transactions, followed by Cash with 344.

3. LOWEST TRANSACTION VOLUME:
   Credit card recorded the lowest transaction volume
   with 311 transactions.

4. AVERAGE TRANSACTION VALUE:
   Cash had the highest average transaction value
   at $326.18, followed by Credit card at $324.01
   and Ewallet at $318.82.

5. GROSS INCOME:
   Cash generated the highest gross income at $5,343.17,
   followed by Ewallet at $5,237.77. */

============================================================

/* Now that I have examined who is buying, what they buying and how they are paying 
I will look at the sales performance over time, this will be critical for inventory planning,
demand forecasting, staffing etc...*/

7. --How does supermarket revenue change over the months?
SELECT
    DATE_TRUNC('month', sale_date)::DATE AS sales_month,
    COUNT(invoice_id) AS total_transactions,
    SUM(quantity) AS units_sold,
    ROUND(SUM(total), 2) AS total_revenue,
    ROUND(AVG(total), 2) AS average_transaction,
    ROUND(SUM(gross_income), 2) AS gross_income
FROM market.supermarket_sales
GROUP BY DATE_TRUNC('month', sale_date)
ORDER BY sales_month;

/* Supermarket performance across Jan, Feb, March of 2019 

1. January was the strongest month, generating $116,291.87
   in revenue, with 352 transactions and 1,965 units sold.

2. February was the weakest month, generating $97,219.37
   in revenue. This represents approximately a 16.4%
   decrease compare to January.

3. March showed signs of recovery. Revenue increased
   approximately 12.6% compared with February.

4. March revenue remained approximately 5.9% below
   January's revenue.

5. Average transaction value declined each month:
   January: $330.37
   February: $320.86
   March: $317.26  */

============================================================

8. --Which days of the week generate the most revenue?

SELECT
    TO_CHAR(sale_date, 'Day') AS day_of_week,
    EXTRACT(DOW FROM sale_date) AS day_number,
    COUNT(invoice_id) AS total_transactions,
    SUM(quantity) AS units_sold,
    ROUND(SUM(total), 2) AS total_revenue,
    ROUND(AVG(total), 2) AS average_transaction,
    ROUND(SUM(gross_income), 2) AS gross_income
FROM market.supermarket_sales
GROUP BY
    TO_CHAR(sale_date, 'Day'),
    EXTRACT(DOW FROM sale_date)
ORDER BY day_number;

/* Sales performance by days of the week.

1. Saturday was the strongest sales day, generating
   $56,120.81 in revenue across 164 transactions,
   approximately 9.1% more revenue than Tuesday.

2. Tuesday was the second strongest day, generating
   $51,482.25 in revenue across 158 transactions.

3. Monday was the weakest sales day, generating
   $37,899.08 across 125 transactions.

4. Saturday had the highest average transaction value
   at $342.20.

5. Monday had the lowest average transaction value
   at $303.19.

6. Saturday generated approximately $18,221.73 more
   revenue than Monday.  */

============================================================

9. --Which product categories generate the most revenue at each branch?

/* This is important because a product category might perform 
 well at one branch but poorly at another branch. It also helps with 
 decision making reagrding a branch inventory, marketing and purchasing */

SELECT 
    branch, city, product_line,
    COUNT(invoice_id) AS total_transactions,
    SUM(quantity) AS units_sold,
    ROUND(SUM(total), 2) AS total_revenue,
    ROUND(AVG(total), 2) AS average_transaction,
    ROUND(SUM(gross_income), 2) AS gross_income,
    ROUND(
        SUM(total) * 100.0 /
        SUM(SUM(total)) OVER (PARTITION BY branch),2
    ) AS branch_revenue_percentage,
    ROUND(
        SUM(total) * 100.0 /
        SUM(SUM(total)) OVER (),2
    ) AS overall_revenue_percentage
FROM market.supermarket_sales
GROUP BY
    branch, city, product_line
ORDER BY
    branch, total_revenue DESC;

/* Best-performing product category at each branch

1. Alex Branch:
   - Home and lifestyle generated the highest revenue
     at $22,417.20, contributing 21.11%.
   - Health and beauty generated the lowest revenue
     at $12,597.75.

2. Cairo Branch:
   - Sports and travel generated the highest revenue
     at $19,988.20 and contributing 18.82%.
   - Health and beauty generated $19,980.66,
     nearly matching the top category.
   - Health and beauty had a higher average transaction
     value of $376.99.

3. Giza Branch:
   - Food and beverages generated the highest revenue
     at $23,766.86 and contributing 21.50%.
   - Home and lifestyle generated the lowest revenue
     at $13,895.55.

4. Giza's Food and beverages category is the strongest
   branch category combination, contributing 7.36%
   of overall supermarket revenue.

5. Each branch has a different top-performing
   product category. This suggests that a single inventory 
   or marketing strategy may not be equally effective at every branch. */

============================================================

10. --Which customer type generates more revenue at each branch?

/* We already know Members generate more revenue overall. 
Now we want to see whether that pattern is consistent across Alex, Cairo, and Giza.*/

SELECT
    branch, city, customer_type,
    COUNT(invoice_id) AS total_transactions,
    SUM(quantity) AS units_sold,
    ROUND(SUM(total), 2) AS total_revenue,
    ROUND(AVG(total), 2) AS average_transaction,
    ROUND(SUM(gross_income), 2) AS gross_income
FROM market.supermarket_sales
GROUP BY
    branch, city, customer_type
ORDER BY
    branch, total_revenue DESC;

/* customer revenue by branch

1. Members generated more revenue than Normal customers
   across all three branches.

2. Alex Branch:
   - Member revenue: $62,895.78, 59.2% of branch revenue.
   - Normal revenue: $43,304.59
   - Revenue difference: $19,591.19
   - Member average transaction: $331.03

3. Cairo Branch:
   - Member revenue: $59,824.17, 56.3% of branch revenue.
   - Normal revenue: $46,373.50
   - Revenue difference: $13,450.67
   - Member average transaction: $330.52

4. Giza Branch:
   - Member revenue: $66,974.82, 60.6% of branch revenue
   - Normal revenue: $43,593.89
   - Revenue difference: $23,380.93
   - Member average transaction: $345.23

5. Giza generated the highest Member revenue.

6. Alex had the largest difference in average
   transaction value between Members and Normal
   customers ($42.33). */

============================================================

11. --Which payment methods generate the most revenue at each branch?

/* Revenue by payment method does not tell us which method is most profitable,
however, it helps us understand payment behavior and plan checkout operations.*/

SELECT
    branch, city, payment,
    COUNT(invoice_id) AS total_transactions,
    SUM(quantity) AS units_sold,
    ROUND(SUM(total), 2) AS total_revenue,
    ROUND(AVG(total), 2) AS average_transaction,
    ROUND(SUM(gross_income), 2) AS gross_income
FROM market.supermarket_sales
GROUP BY
    branch, city, payment
ORDER BY
    branch, total_revenue DESC;

/* The Payment method with the most revenue in the 3 branches

1. Alex:
   - Ewallet generated the highest revenue: $39,324.37.
   - Ewallet had the highest transaction count: 126.
   - Credit card had the lowest transaction count: 104.

2. Cairo:
   - Credit card generated the highest revenue: $37,344.86.
   - Ewallet generated the lowest revenue: $33,513.35.
   - Ewallet had the highest transaction count: 113.
   - Credit card had a higher average transaction value.

3. Giza:
   - Cash generated the highest revenue: $43,085.86.
   - Cash had the highest transaction count: 124.
   - Credit card generated the lowest revenue: $30,327.47.
   - Ewallet had the highest average transaction value:
     $350.52.

4. Payment preferences vary across the three branches.*/

============================================================

12. --Which branches receive the highest average customer ratings?

/* Let's look at which branches and product categories received the highest customer ratings,
because revenue alone does not tell us whether customers are satisfied or not. */

SELECT
    branch, city,
    COUNT(rating) AS total_ratings,
    ROUND(AVG(rating), 2) AS average_rating,
    MIN(rating) AS lowest_rating,
    MAX(rating) AS highest_rating
FROM market.supermarket_sales
GROUP BY
    branch, city
ORDER BY average_rating DESC;

/*  Customer rating by branch 

1. Giza:
   - Highest average rating: 7.07.
   - Total ratings: 328.
   (Giza leads in both overall revenue and average customer rating. 
   This cannot conclude that higher customer rating caused higher revenue, 
   but is worth looking into.)

2. Alex:
   - Average rating: 7.03.
   - Total ratings: 340.
   - Highest number of customer ratings.

3. Cairo:
   - Lowest average rating: 6.82.
   - Total ratings: 332.

4. The difference between the highest and lowest
   branch average ratings is 0.25 points.

5. All three branches received ratings between
   4.0 and 10.0.  */

============================================================

13. --Do Members and Normal customers have different average customer ratings?

/* Let's compare customer satisfaction between Members and Normal customers. 
We know Higher spending does not necessarily mean higher customer satisfaction. */

SELECT
    customer_type,
    COUNT(rating) AS total_ratings,
    ROUND(AVG(rating), 2) AS average_rating,
    MIN(rating) AS lowest_rating,
    MAX(rating) AS highest_rating
FROM market.supermarket_sales
GROUP BY customer_type
ORDER BY average_rating DESC;

/* Rating of classic members vs normal customers

1. Normal customers:
   - Average rating: 7.04.
   - Total ratings: 435.

2. Members:
   - Average rating: 6.92.
   - Total ratings: 565.

3. Normal customers gave an average rating 0.12
   points higher than Members.

4. Members generated more revenue in the earlier
   customer-type analysis:
   - Member revenue: $189,694.76.
   - Normal revenue: $133,271.99.

5. Members generate higher revenue, while Normal
   customers give slightly higher average ratings. */

============================================================

14. -- Which hours of the day generate the most revenue and customer transactions?

/* Let's find out whot hour generate the most sale, this will help with scheduling, 
staffing, customer demand and other daily operations. */

SELECT
    EXTRACT(HOUR FROM sale_time) AS sales_hour,
    COUNT(invoice_id) AS total_transactions,
    SUM(quantity) AS units_sold,
    ROUND(SUM(total), 2) AS total_revenue,
    ROUND(AVG(total), 2) AS average_transaction,
    ROUND(SUM(gross_income), 2) AS gross_income
FROM market.supermarket_sales
GROUP BY EXTRACT(HOUR FROM sale_time)
ORDER BY sales_hour;

/* Revenue by the hours 

1. 7 PM generated the highest revenue at $39,699.51,
   with 113 transactions and 649 units sold.

2. 2 PM had the highest average transaction value
   at $371.43.

3. 1 PM was another strong sales period, generating
   $34,723.23 in revenue.

4. 5 PM had the fewest transactions, with 74.

5. 8 PM generated the lowest total revenue at
   $22,969.53.

6. The results suggest that customer activity is concentrated 
around certain hours, particularly 1 PM and 7 PM. */

============================================================

15. -- Let's look at sales performance by time period 

/* We look at the sales by time block, morning, afternoon, evening, using CTE and CASE. */

WITH sales_by_period AS (
    SELECT
        CASE
            WHEN EXTRACT(HOUR FROM sale_time) BETWEEN 10 AND 11
                THEN 'Morning'
            WHEN EXTRACT(HOUR FROM sale_time) BETWEEN 12 AND 16
                THEN 'Afternoon'
            WHEN EXTRACT(HOUR FROM sale_time) BETWEEN 17 AND 20
                THEN 'Evening'
        END AS time_period,
        invoice_id,
        quantity,
        total,
        gross_income
    FROM market.supermarket_sales
)

SELECT
    time_period,
    COUNT(invoice_id) AS total_transactions,
    SUM(quantity) AS units_sold,
    ROUND(SUM(total), 2) AS total_revenue,
    ROUND(AVG(total), 2) AS average_transaction,
    ROUND(SUM(gross_income), 2) AS gross_income
FROM sales_by_period
GROUP BY time_period
ORDER BY
    CASE time_period
        WHEN 'Morning' THEN 1
        WHEN 'Afternoon' THEN 2
        WHEN 'Evening' THEN 3
    END;

/*  Sales by time period 

1. Afternoon generated the highest revenue at
   $148,023.34, representing approximately 45.8%
   of total revenue.

2. Evening generated $113,144.60, accounting for
   approximately 35.0% of total revenue.

3. Morning generated the lowest revenue at
   $61,798.81, representing approximately 19.1%
   of total revenue.

4. Afternoon had the highest transaction volume
   with 454 transactions and 2,531 units sold.

5. Afternoon also had the highest average
   transaction value at $326.04. */

============================================================

16.--Which product categories generate the most revenue during different periods of the day?

WITH sales_by_period AS (
    SELECT
        product_line,
        CASE
            WHEN EXTRACT(HOUR FROM sale_time) BETWEEN 10 AND 11
                THEN 'Morning'
            WHEN EXTRACT(HOUR FROM sale_time) BETWEEN 12 AND 16
                THEN 'Afternoon'
            WHEN EXTRACT(HOUR FROM sale_time) BETWEEN 17 AND 20
                THEN 'Evening'
        END AS time_period,
        invoice_id,
        quantity,
        total,
        gross_income
    FROM market.supermarket_sales
)

SELECT
    product_line, time_period,
    COUNT(invoice_id) AS total_transactions,
    SUM(quantity) AS units_sold,
    ROUND(SUM(total), 2) AS total_revenue,
    ROUND(AVG(total), 2) AS average_transaction,
    ROUND(SUM(gross_income), 2) AS gross_income
FROM sales_by_period
GROUP BY
    product_line, time_period
ORDER BY
    product_line,
    CASE time_period
        WHEN 'Morning' THEN 1
        WHEN 'Afternoon' THEN 2
        WHEN 'Evening' THEN 3
    END;
    
/* Product line performance by time period

1. Afternoon generated the highest revenue across
   all six product categories.

2. Home and lifestyle had the highest morning
   revenue at $12,388.06.

3. Sports and travel generated the highest
   afternoon revenue at $28,174.40.

4. Electronic accessories generated the highest
   evening revenue at $21,932.97.

5. Sports and travel had the highest afternoon
   transaction volume with 86 transactions.

6. Home and lifestyle had the highest evening
   average transaction value at $370.51. */

============================================================

17.--How does product category performance differ between female and male customers?

SELECT
    gender, product_line,
    COUNT(invoice_id) AS total_transactions,
    SUM(quantity) AS units_sold,
    ROUND(SUM(total), 2) AS total_revenue,
    ROUND(AVG(total), 2) AS average_transaction,
    ROUND(SUM(gross_income), 2) AS gross_income
FROM market.supermarket_sales
GROUP BY
    gender, product_line
ORDER BY
    gender, total_revenue DESC;

/* Sales by gender in the product line 

1. Female customers generated the highest revenue
   in five of the six product categories.

2. Food and beverages generated the highest revenue
   among female customers at $36,465.80.

3. Health and beauty generated the highest revenue
   among male customers at $25,775.01.

4. Food and beverages had the largest revenue
   difference between customer groups at $16,786.75.

5. Health and beauty was the only category where
   male customers generated higher revenue.

6. Female customers recorded more transactions
   in all six product categories. */

============================================================

18.--What percentage of total revenue comes from each product category?

/* This will give us an understanding of how much each category contribute to the business */

SELECT
    product_line,
    ROUND(SUM(total), 2) AS total_revenue,
    ROUND(
        SUM(total) * 100.0 /
        SUM(SUM(total)) OVER (), 2 ) AS revenue_percentage,
    SUM(quantity) AS units_sold,
    ROUND(SUM(gross_income), 2) AS gross_income
FROM market.supermarket_sales
GROUP BY product_line
ORDER BY total_revenue DESC;

/* Percentage of supermarket revenue by product category 

1. Food and beverages generated the highest revenue,
   contributing 17.38% of total revenue.

2. Sports and travel ranked second, contributing 17.07%.

3. Electronic accessories ranked third, contributing 16.82%.

4. Health and beauty generated the lowest revenue,
   contributing 15.23%.

5. The top three product categories contributed
   approximately 51.27% of total revenue.

6. Revenue contributions are relatively balanced across
   all six product categories.

7. Electronic accessories sold the most units (971),
   demonstrating that the category with the highest
   unit volume does not necessarily generate the
   highest revenue. */

============================================================

19.--What percentage of each branch's revenue comes from Members and Normal customers?

SELECT
    branch, city, customer_type,
    COUNT(invoice_id) AS total_transactions,
    ROUND(SUM(total), 2) AS total_revenue,
    ROUND(
        SUM(total) * 100.0 /
        SUM(SUM(total)) OVER (PARTITION BY branch),2
    ) AS branch_revenue_percentage,
    ROUND(
        SUM(total) * 100.0 /
        SUM(SUM(total)) OVER (), 2
    ) AS overall_revenue_percentage
FROM market.supermarket_sales
GROUP BY
    branch, city, customer_type
ORDER BY
    branch, customer_type;

/* Revenue percentage by each branch by customer type

1. Members contribute more revenue than Normal customers
   across all three branches.

2. Giza has the highest Member revenue contribution
   at 60.57% of its branch revenue.

3. Cairo has the lowest Member revenue contribution
   at 56.33%.

4. Giza Members contribute 20.74% of total supermarket
   revenue, the highest contribution among all six
   branch and customer-type combinations.

5. Alex Members contribute 19.47% of overall revenue.

6. Cairo Members contribute 18.52% of overall revenue.

7. Member revenue contribution ranges from 56.33%
   to 60.57% across the three branches. */

============================================================

20.--How does revenue change from one day to another?
--Which dates generate the highest and lowest sales?

WITH daily_sales AS (

    SELECT
        sale_date,
        TO_CHAR(sale_date, 'Day') AS day_of_week,
        COUNT(invoice_id) AS total_transactions,
        SUM(quantity) AS units_sold,
        SUM(total) AS daily_revenue,
        AVG(total) AS average_transaction_value,
        SUM(gross_income) AS daily_gross_income
    FROM market.supermarket_sales
    GROUP BY
        sale_date,
        TO_CHAR(sale_date, 'Day')
)

SELECT
    sale_date,
    day_of_week,
    total_transactions,
    units_sold,
    ROUND(daily_revenue, 2) AS daily_revenue,
    ROUND(average_transaction_value, 2) AS average_transaction_value,
    ROUND(daily_gross_income, 2) AS daily_gross_income,

    RANK() OVER (
        ORDER BY daily_revenue DESC
    ) AS revenue_rank,

    DENSE_RANK() OVER (
        ORDER BY daily_revenue DESC
    ) AS dense_revenue_rank

FROM daily_sales
ORDER BY revenue_rank ASC;

/* Dates that generated the highest and lowest revenue, and where they RANK.

1. March 9, 2019 generated the highest daily revenue
   at $7,474.05, ranking first among all 89 sales days.

2. February 13, 2019 generated the lowest daily revenue
   at $934.24, ranking 89th.

3. The difference between the highest and lowest
   daily revenue was $6,539.81.

4. March 9 recorded 16 transactions and 99 units sold,
   with an average transaction value of $467.13.

5. February 7 recorded the highest transaction count
   with 20 transactions, and ranked second with $7,228.21 daily revenue.

6. February 11 recorded the highest average transaction
   value at $567.77, despite having only 8 transactions.

7.March 14, 2019 ranked third with $7,214.63

8. Daily revenue is influenced by both transaction
   volume and average transaction value. */

============================================================

21. /* How much did daily revenue increase or decrease compared with the previous day?

    using LAG, we will compare current performance with previous performance to see 
    if revenue increased or decreased */

WITH daily_sales AS (

    SELECT
        sale_date,
        COUNT(invoice_id) AS total_transactions,
        SUM(quantity) AS units_sold,
        SUM(total) AS daily_revenue
    FROM market.supermarket_sales
    GROUP BY sale_date),

daily_comparison AS (

    SELECT
        sale_date,
        total_transactions,
        units_sold,
        daily_revenue,

        LAG(daily_revenue) OVER (
            ORDER BY sale_date) AS previous_day_revenue
    FROM daily_sales
)

SELECT
    sale_date,
    total_transactions,
    units_sold,

    ROUND(daily_revenue, 2) AS daily_revenue,
    ROUND(previous_day_revenue, 2) AS previous_day_revenue,
    ROUND(daily_revenue - previous_day_revenue, 2) AS revenue_difference,
    ROUND(
        (daily_revenue - previous_day_revenue)
        * 100.0 / NULLIF(previous_day_revenue, 0), 2) AS revenue_percentage_change
FROM daily_comparison
ORDER BY sale_date;

/* Daily revenue changes.

1. Daily revenue fluctuated considerably throughout the three-month reporting period.

2. March 14 recorded the largest dollar increase, growing by $5,151.03 compared with the previous day.

3. March 19 recorded the largest percentage increase at 344.02%.

4. March 15 experienced the largest dollar decrease, declining by $4,272.22.

5. March 18 recorded a 34.58% decrease compared with the previous day.*/

============================================================
