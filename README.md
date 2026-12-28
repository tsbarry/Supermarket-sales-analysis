# Supermarket Sales Analysis

## Table of Contents

1. [Project Overview](#project-overview)
2. [Tableau Dashboard](#Tableau-Dashboard)
3. [Project Objectives](#project-objectives)
4. [Tools & Technologies](#tools--technologies)
5. [Dataset Description](#dataset-description)
6. [Database Setup & Preparation](#database-setup--preparation)
7. [Exploratory Data Analysis](#exploratory-data-analysis-eda)
8. [Key Business Findings](#key-business-findings)
9. [Recommendations](#recommendations)

## Project Overview

This project explores supermarket sales data using PostgreSQL and SQL to identify business trends, evaluate sales performance, and generate actionable business insights.

The analysis focuses on three supermarket branches and examines sales performance across product lines, customer segments, payment methods, time periods, and customer ratings.

The goal is to use data analytics to understand business performance, identify opportunities for improvement, and support data-driven decision-making.

## Tableau Dashboard

Explore the interactive Supermarket Sales Performance Dashboard:

[View Interactive Dashboard on Tableau Public](https://public.tableau.com/app/profile/thierno.barry8424/viz/SupermarketSalesPerformanceDashboard_17984808297830/SUPERMARKETSALESPERFORMANCEDASHBOARD)

## Project Objectives

- Evaluate overall supermarket sales performance.
- Compare revenue and transaction activity across branches.
- Identify top-performing and underperforming product lines.
- Analyze customer purchasing behavior and customer segments.
- Examine payment method preferences.
- Identify daily, monthly, and hourly sales trends.
- Evaluate customer ratings across different business categories.
- Develop data-driven business recommendations.

## Tools & Technologies

| Tool | Purpose |
|---|---|
| PostgreSQL 14 | Database management and SQL analysis |
| SQL | Data cleaning, aggregation, exploratory analysis, and business insights |
| Python | Database creation and CSV data loading |
| Psycopg2 | Connecting Python to PostgreSQL |
| Visual Studio Code | SQL and Python development environment |
| Git & GitHub | Version control and project documentation|
| Tableau/Power BI | Visual analytical platform|


## Dataset Description

The project uses a supermarket sales dataset containing 1,000 transactions collected across three branches.

**Dataset characteristics:**

- Total records: 1,000
- Unique invoices: 1,000
- Branches: Alex, Cairo, and Giza
- Cities: Yangon, Mandalay, and Naypyitaw
- Product categories: 6
- Customer types: Member and Normal
- Payment methods: Cash, Credit card, and Ewallet
- Date range: January 1, 2019 – March 30, 2019

The dataset includes transaction details such as invoice IDs, product lines, unit prices, quantities, sales totals, payment methods, dates, times, gross income, and customer ratings.

## Database Setup & Preparation

The dataset was imported into PostgreSQL using Python and the Psycopg2 library.

### Data Preparation Process

1. Created a PostgreSQL database.
2. Created the `market` schema and `supermarket_sales` table.
3. Defined appropriate data types for each column.
4. Imported the CSV dataset using Python and Psycopg2.
5. Verified the imported record count.

### Data Quality Checks

The following checks were performed before exploratory analysis:

| Data Quality Check | Result |
|---|---|
| Total records | 1,000 |
| Unique invoice IDs | 1,000 |
| Missing values in checked columns | None |
| Duplicate invoice IDs | None |
| Invalid numerical values in checked fields | None |
| Sales calculation accuracy | Good |
| Missing dates and times | None |
| Branch and city consistency | Good |

The validation process confirmed that the dataset passed the checks performed and was ready for exploratory data analysis.

## Exploratory Data Analysis (EDA)

Exploratory Data Analysis using SQL queries was completed to investigate supermarket sales performance and customer behavior.

### 1. Overall Sales Performance
- Total revenue and gross income.
- Total transactions and units sold.
- Average, minimum, and maximum transaction values.

### 2. Branch Performance
- Revenue and transaction comparisons across branches.
- Branch revenue contribution.
- Product category performance by branch.
- Branch performance rankings.

### 3. Product Line Analysis
- Revenue and transaction performance by product line.
- Units sold and average transaction values.
- Product category revenue contribution.
- Product performance across branches and time periods.

### 4. Customer Analysis
- Member versus Normal customer performance.
- Revenue contribution by customer type.
- Customer purchasing behavior across branches.
- Gender-based purchasing patterns.

### 5. Payment Method Analysis
- Revenue and transaction volume by payment method.
- Payment preferences across branches.
- Payment method revenue contribution and rankings.

### 6. Time-Based Sales Analysis
- Monthly and daily sales trends.
- Sales performance by day of the week.
- Hourly sales performance.
- Morning, afternoon, and evening comparisons.
- Daily revenue changes using SQL window functions.

### 7. Customer Rating Analysis
- Average customer ratings by branch.
- Ratings by product line.
- Ratings by customer type and payment method.

### SQL Concepts Applied

The project demonstrates practical use of:

- Aggregate functions: `SUM()`, `AVG()`, `COUNT()`, `MIN()`, `MAX()`
- Conditional aggregation: `CASE WHEN`
- Grouping and filtering: `GROUP BY`, `HAVING`, `WHERE`
- Common Table Expressions (CTEs)
- Date and time functions
- Subqueries
- Window functions: `RANK()`, `DENSE_RANK()`, `LAG()`
- Percentage contribution and period-over-period calculations.

## Key Business Findings

The exploratory analysis revealed several important findings:

### 1. Overall Sales Performance
- Total revenue reached **$322,966.75** across 1,000 transactions.
- The average transaction value was **$322.97**.
- Total units sold reached **5,510**.
- Gross income was **$15,379.37**.

### 2. Branch Performance
- Giza generated the highest revenue at **$110,568.71**, contributing approximately 34.24% of total revenue.
- Alex recorded the highest transaction volume with 340 transactions.
- Alex and Cairo generated nearly identical revenue.

### 3. Product Line Performance
- Food and Beverages generated the highest revenue at **$56,144.84**.
- Health and Beauty generated the lowest revenue at **$49,193.74**.
- Revenue was relatively balanced across all six product categories.

### 4. Customer Behavior
- Members generated **$189,694.76** in revenue, compared with $133,271.99 from Normal customers.
- Members had a higher average transaction value across all three branches.
- Member transactions represented 56.5% of all transactions.

### 5. Payment Methods
- Cash generated the highest revenue at **$112,206.57**.
- Ewallet transactions generated $109,993.11.
- Credit cards generated $100,767.07.

### 6. Time-Based Sales Trends
- January generated the highest monthly revenue at **$116,291.87**.
- Saturday was the strongest day of the week, generating $56,120.81.
- 7 PM recorded the highest hourly revenue at $39,699.51.
- Afternoon sales generated approximately 45.8% of total revenue.

### 7. Customer Ratings
- Giza recorded the highest average customer rating at 7.07.
- Food and Beverages received the highest average product-line rating at 7.11.
- Differences in customer ratings across payment methods and customer types were relatively small.

## Recommendations

Based on the findings from the exploratory data analysis, the following recommendations could help improve supermarket performance:

### 1. Strengthen Underperforming Product Categories
Health and Beauty generated the lowest revenue among the six product categories.

**Recommendation:**
- Review product assortment and pricing.
- Evaluate inventory availability and product demand.
- Test targeted promotions to encourage purchases.
- Monitor sales performance after promotional campaigns.

### 2. Maintain and Grow Member Engagement
Members generated more revenue and had higher average transaction values than Normal customers.

**Recommendation:**
- Continue investing in membership benefits.
- Develop targeted loyalty promotions.
- Monitor repeat purchases and average transaction value.
- Test strategies to convert occasional customers into members.

### 3. Optimize Branch Level Strategies
Giza generated the highest overall revenue, while Alex recorded the most transactions.

**Recommendation:**
- Investigate the practices and product mix contributing to Giza's higher average transaction value.
- Review Alex's high transaction volume for opportunities to increase basket size.
- Develop branch-specific strategies based on local customer purchasing patterns.

### 4. Align Staffing and Inventory With Sales Patterns
Afternoon sales generated the largest share of revenue, and 7 PM was the strongest individual sales hour.

**Recommendation:**
- Review staffing schedules during high-volume periods.
- Monitor inventory levels to reduce potential stockouts.
- Use hourly and daily sales trends to improve operational planning.

### 5. Monitor Customer Experience
Giza had the highest average customer rating, while Cairo had the lowest.

**Recommendation:**
- Investigate customer feedback and operational differences between branches.
- Identify opportunities to improve the customer experience in Cairo.
- Monitor customer ratings alongside sales performance.

### 6. Continue Monitoring Payment Preferences
Cash and Ewallet payments accounted for most revenue.

**Recommendation:**
- Maintain reliable payment processing across all payment methods.
- Monitor payment trends over time.
- Evaluate transaction costs before making decisions about payment incentives.
