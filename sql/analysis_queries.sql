-- ============================================
-- Tata Motors Car Analytics - SQL Queries
-- Author: Sameer Sinha
-- GitHub: github.com/up-code137
-- LinkedIn: linkedin.com/in/sameersinha-de
-- Database: PostgreSQL | Table: tata_sales
-- Records: 100,000 | Period: 2000-2025
-- ============================================


-- ==================== SALES ANALYSIS ====================

-- Query 1: Best Selling Models by Units Sold
SELECT model, SUM(sales_units) AS total_units_sold
FROM tata_sales
GROUP BY model
ORDER BY total_units_sold DESC;

-- Query 2: Yearly Sales Trend
SELECT sale_year, SUM(sales_units) AS total_units_sold
FROM tata_sales
GROUP BY sale_year
ORDER BY sale_year;

-- Query 3: Region Wise Sales
SELECT region, SUM(sales_units) AS total_units_sold
FROM tata_sales
GROUP BY region
ORDER BY total_units_sold DESC;

-- Query 4: Total Number of Dealers
SELECT COUNT(DISTINCT(dealer_name)) AS total_dealers
FROM tata_sales;

-- Query 5: Total Number of Cities
SELECT COUNT(DISTINCT(dealer_city)) AS total_cities
FROM tata_sales;

-- Query 6: Sales by Dealer City
SELECT dealer_city, SUM(sales_units) AS total_units_sold
FROM tata_sales
GROUP BY dealer_city
ORDER BY total_units_sold DESC;

-- Query 7: Sales by Fuel Type
SELECT fuel_type, SUM(sales_units) AS total_units_sold
FROM tata_sales
GROUP BY fuel_type
ORDER BY total_units_sold DESC;

-- Query 8: Top 5 Models by Revenue
SELECT model, SUM(sale_price_inr) AS revenue
FROM tata_sales
GROUP BY model
ORDER BY revenue DESC
LIMIT 5;

-- Query 9: Yearly Revenue Trend
SELECT sale_year, SUM(sale_price_inr) AS revenue
FROM tata_sales
GROUP BY sale_year
ORDER BY revenue DESC;

-- Query 10: Monthly Revenue Trend
SELECT sale_year, sale_month, SUM(sale_price_inr) AS revenue_per_month
FROM tata_sales
GROUP BY sale_month, sale_year
ORDER BY revenue_per_month DESC;


-- ==================== PRODUCT ANALYSIS ====================

-- Query 11: Top 10 Models by Average Mileage (Excluding EVs)
SELECT model, AVG(mileage_kmpl) AS mileage
FROM tata_sales
WHERE fuel_type != 'Electric'
GROUP BY model
ORDER BY mileage DESC
LIMIT 10;

-- Query 12: Average Sale Price by Model
SELECT model, AVG(sale_price_inr) AS avg_sales_price
FROM tata_sales
GROUP BY model
ORDER BY avg_sales_price DESC;

-- Query 13: Revenue and Units Sold by Body Type
SELECT body_type, SUM(sale_price_inr) AS total_revenue, SUM(sales_units) AS total_units_sold
FROM tata_sales
GROUP BY body_type
ORDER BY total_units_sold;


-- ==================== WINDOW FUNCTIONS ====================

-- Query 14: Top 3 Models per Region (DENSE_RANK)
SELECT region, model, total_units, rnk
FROM (
    SELECT region, model, SUM(sales_units) AS total_units,
    DENSE_RANK() OVER (PARTITION BY region ORDER BY SUM(sales_units) DESC) AS rnk
    FROM tata_sales
    GROUP BY region, model
) ranked
WHERE rnk <= 3;

-- Query 15: Rank Models by Total Revenue (RANK)
SELECT model, total_revenue, rnk
FROM (
    SELECT model, SUM(sale_price_inr) AS total_revenue,
    RANK() OVER (ORDER BY SUM(sale_price_inr) DESC) AS rnk
    FROM tata_sales
    GROUP BY model
) ranked;

-- Query 16: Top 2 Fuel Types per Region (DENSE_RANK)
SELECT region, fuel_type, total_units, rnk
FROM (
    SELECT region, fuel_type, SUM(sales_units) AS total_units,
    DENSE_RANK() OVER (PARTITION BY region ORDER BY SUM(sales_units) DESC) AS rnk
    FROM tata_sales
    GROUP BY region, fuel_type
) ranked
WHERE rnk <= 2;

-- Query 17: Running Total of Yearly Sales and Revenue (SUM OVER)
SELECT sale_year, total_units, total_revenue,
    SUM(total_units) OVER (ORDER BY sale_year) AS running_total_units,
    SUM(total_revenue) OVER (ORDER BY sale_year) AS running_total_revenue
FROM (
    SELECT sale_year, SUM(sales_units) AS total_units, SUM(sale_price_inr) AS total_revenue
    FROM tata_sales
    GROUP BY sale_year
) yearly_runningTotal;

-- Query 18: Top 3 Dealers per City (RANK)
SELECT dealer_name, dealer_city, total_units, rnk
FROM (
    SELECT dealer_name, dealer_city, SUM(sales_units) AS total_units,
    RANK() OVER (PARTITION BY dealer_city ORDER BY SUM(sales_units) DESC) AS rnk
    FROM tata_sales
    GROUP BY dealer_name, dealer_city
) dealers
WHERE rnk <= 3;

-- Query 19: Each Model Sales as Percentage of Total (SUM OVER without PARTITION)
SELECT model, total_units,
ROUND(total_units * 100.0 / SUM(total_units) OVER (), 2) AS percentage
FROM (
    SELECT model, SUM(sales_units) AS total_units
    FROM tata_sales
    GROUP BY model
) model_sales
ORDER BY percentage DESC;

-- Query 20: Month over Month Revenue Growth (LAG)
SELECT sale_year, sale_month, revenue,
LAG(revenue) OVER (ORDER BY sale_year, sale_month) AS prev_month_revenue,
revenue - LAG(revenue) OVER (ORDER BY sale_year, sale_month) AS growth
FROM (
    SELECT sale_year, sale_month, SUM(sale_price_inr) AS revenue
    FROM tata_sales
    GROUP BY sale_year, sale_month
) monthly;

-- Query 21: Best Selling Model Each Year (RANK with PARTITION BY year)
SELECT sale_year, model, total_units
FROM (
    SELECT sale_year, model, SUM(sales_units) AS total_units,
    RANK() OVER (PARTITION BY sale_year ORDER BY SUM(sales_units) DESC) AS rnk
    FROM tata_sales
    GROUP BY sale_year, model
) year_model
WHERE rnk = 1;

-- Query 22: Row Numbers per Region by Sale Date (ROW_NUMBER)
SELECT record_id, region, sales_date,
ROW_NUMBER() OVER (PARTITION BY region ORDER BY sales_date) AS row_num
FROM tata_sales;