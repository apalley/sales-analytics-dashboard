--query 1: monthly sales trend
--purpose: track revenue over time to identify seasonal patterns
SELECT 
    substr(order_date, -4, 4) || '-' || substr(order_date, 1, instr(order_date, '/') - 1) as month,
    ROUND(SUM(sales), 2) as monthly_sales
FROM orders
GROUP BY month
ORDER BY month;

--query 2: top 10 products by revenue
--purpose: identify best-selling products
SELECT 
	product_name,
	ROUND(SUM(sales), 2) as total_sales
FROM orders
GROUP BY product_name
ORDER BY total_sales DESC
LIMIT 10;

--query 3: profit margin by category
--purpose: compare profit fpr each category
--formula: (total profit / total sales) * 100
SELECT 
    category,
    ROUND(SUM(sales), 2) as total_sales,
    ROUND(SUM(profit), 2) as total_profit,
    ROUND((SUM(profit) / SUM(sales)) * 100, 2) as profit_margin_pct
FROM orders
GROUP BY category
ORDER BY profit_margin_pct DESC;

--query 4: customer segment analysis
--purpose: compare profit between customer segments
SELECT
	segment,
	ROUND(SUM(sales), 2) as total_sales,
	ROUND(SUM(profit), 2) as total_profit,
	ROUND((SUM(profit) / SUM(sales)) * 100, 2) as profit_margin_pct
FROM orders
GROUP BY segment
ORDER BY profit_margin_pct DESC;

--query 5: top 10 customers by revenue
--purpose: identify customers who spend most
SELECT 
	customer_name,
	ROUND(SUM(sales), 2) as total_sales
FROM orders
GROUP BY customer_name
ORDER BY total_sales DESC
LIMIT 10;

--query 6: regional performance comparison
--purpose: compare different business metrics across regions
SELECT
	region,
	ROUND(SUM(sales), 2) as total_sales,
	ROUND(SUM(profit), 2) as total_profit,
	COUNT(*) as order_count,
	ROUND(AVG(sales), 2) as avg_order_value,
	ROUND((SUM(profit) / SUM(sales)) * 100, 2) as profit_margin_pct
FROM orders
GROUP BY region
ORDER BY total_sales DESC;

--query 7: discount analysis
--purpose: understand impact of discounts on profit
-- key findings: orders with 20%+ discounts are losing money (-37%)
SELECT 
    CASE 
        WHEN discount = 0 THEN 'No Discount'
        WHEN discount > 0 AND discount <= 0.1 THEN '1-10% Off'
        WHEN discount > 0.1 AND discount <= 0.2 THEN '11-20% Off'
        WHEN discount > 0.2 THEN '20%+ Off'
    END as discount_range,
    COUNT(*) as order_count,
    ROUND(AVG(discount) * 100, 2) as avg_discount_pct,
    ROUND(SUM(sales), 2) as total_sales,
    ROUND(SUM(profit), 2) as total_profit,
    ROUND((SUM(profit) / SUM(sales)) * 100, 2) as profit_margin_pct
FROM orders
GROUP BY discount_range
ORDER BY avg_discount_pct;

--query 8: sub-category performance deep dive
--purpose: identify profit of sub-categories
--key findings:
--	-tables: -8.56% (losing $17k)
--	-bookcases: -3.02% (losing $3k)
--	-paper products: 43%+ (very profitable)
SELECT
	category,
	sub_category,
	COUNT(*) as order_count,
    ROUND(AVG(discount) * 100, 2) as avg_discount_pct,
    ROUND(SUM(sales), 2) as total_sales,
    ROUND(SUM(profit), 2) as total_profit,
    ROUND((SUM(profit) / SUM(sales)) * 100, 2) as profit_margin_pct
FROM orders
GROUP BY category, sub_category
ORDER BY profit_margin_pct ASC;

--query 9: shipping mode analysis
--purpose: compare profit between shipping methods
--key findings: first class -> higher margins (13.93%) -> premium customers
--				standard class -> lower margins (12.08%) -> price-sensitive customers
SELECT 
    ship_mode,
    COUNT(*) as order_count,
    ROUND(AVG(sales), 2) as avg_order_value,
    ROUND(SUM(sales), 2) as total_sales,
    ROUND(SUM(profit), 2) as total_profit,
    ROUND((SUM(profit) / SUM(sales)) * 100, 2) as profit_margin_pct
FROM orders
GROUP BY ship_mode
ORDER BY profit_margin_pct DESC;

--query 10: year-over-year growth analysis
--purpose: track business growth over time
--key findings: sales grew 51% from 2014-2017, profit grew 88%
SELECT 
    substr(order_date, -4, 4) as year,
    COUNT(*) as orders,
    ROUND(SUM(sales), 2) as total_sales,
    ROUND(SUM(profit), 2) as total_profit,
	ROUND((SUM(profit) / SUM(sales)) * 100, 2) as profit_margin_pct
FROM orders
GROUP BY year
ORDER BY year;

--query 11: repeat customer analysis
--purpose: analyze customer loyalty and retention
--key findings: 99.4% repeat customer rate
--				only 5 1-time buyers out of 793 customers
--				frequent buyers represent 89% of customers and 97% of revenue
SELECT 
    CASE 
        WHEN order_count = 1 THEN 'One-Time Customer'
        WHEN order_count BETWEEN 2 AND 5 THEN 'Occasional (2-5 orders)'
        WHEN order_count > 5 THEN 'Frequent (6+ orders)'
    END as customer_type,
    COUNT(*) as num_customers,
    ROUND(SUM(total_customer_sales), 2) as total_revenue,
    ROUND(AVG(total_customer_sales), 2) as avg_revenue_per_customer
FROM (
    SELECT 
        customer_name,
        COUNT(*) as order_count,
        SUM(sales) as total_customer_sales
    FROM orders
    GROUP BY customer_name
) customer_summary
GROUP BY customer_type
ORDER BY total_revenue DESC;

--query 12: product category performance by region
--purpose: identify regional product mix issues
--key findings: central furniture: -1.75% margin (losing $2,871)
--				central office supplies: only 5.32% margin
--				west office supplies: 23.82% margin (best anywhere)
--				regional problem = wrong product mix, not region itself
SELECT
	region,
	category,
	COUNT(*) as orders,
	ROUND(SUM(sales), 2) as total_sales,
	ROUND(SUM(profit), 2) as total_profit,
	ROUND((SUM(profit) / SUM(sales)) * 100, 2) as profit_margin_pct
FROM orders
GROUP BY region, category
ORDER BY region, profit_margin_pct DESC;

--query 13: monthly profit trends by category
--purpose: time-series data for visualizing category performance over time
--use in tableau: line chart showing profit trends
SELECT 
    substr(order_date, -4, 4) || '-' || substr(order_date, 1, instr(order_date, '/') - 1) as month,
    category,
    ROUND(SUM(sales), 2) as monthly_sales,
    ROUND(SUM(profit), 2) as monthly_profit
FROM orders
GROUP BY month, category
ORDER BY month, category;

--query 14: customer lifetime value analysis
--purpose: identify most valuable customers and their buying patterns
--top customer: Sean Miller - $25,043 lifetime value, $1,669 avg order value
SELECT 
    customer_name,
    COUNT(*) as total_orders,
    ROUND(SUM(sales), 2) as lifetime_value,
    MIN(order_date) as first_order,
    MAX(order_date) as last_order,
    ROUND(SUM(sales) / COUNT(*), 2) as avg_order_value
FROM orders
GROUP BY customer_name
ORDER BY lifetime_value DESC
LIMIT 20;