--First create a schema.sql to create a schema and table. 

--drop schema if exits so that everytime we run the code it will not keep telling us that the schema exist.

DROP SCHEMA IF EXISTS Market CASCADE;

CREATE SCHEMA Market;

--drop table if exit and create the table with the data types, then grant privilages of tables to the DB.

DROP TABLE IF EXISTS Market.supermarket_sales;

CREATE TABLE Market.supermarket_sales (
    invoice_id VARCHAR(100),
    branch VARCHAR(50),
    city VARCHAR(100),
    customer_type VARCHAR(100),
    gender VARCHAR(50),
    product_line VARCHAR(100),
    unit_price NUMERIC(10, 2),
    quantity INTEGER,
    tax_5_percent NUMERIC(10, 4),
    total NUMERIC(10, 4),
    sale_date DATE,
    sale_time TIME,
    payment VARCHAR(30),
    cogs NUMERIC(10, 4),
    gross_margin_percentage NUMERIC(10, 4),
    gross_income NUMERIC(10, 4),
    rating NUMERIC(3, 1)
);


-- GRANT ALL PRIVILEGES ON all tables in SCHEMA Market TO postgres;