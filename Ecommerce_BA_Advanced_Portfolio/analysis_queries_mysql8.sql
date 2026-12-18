-- Advanced E-commerce Business Analysis | MySQL 8+
-- Import ecommerce_orders.csv as ecommerce_orders.
-- Dates should be DATE; monetary fields DECIMAL(14,2).

-- 01 | Data quality and coverage
SELECT COUNT(*) AS row_count,
       COUNT(DISTINCT Order_ID) AS distinct_orders,
       SUM(Order_ID IS NULL) AS missing_order_ids,
       MIN(Order_Date) AS first_order_date,
       MAX(Order_Date) AS last_order_date
FROM ecommerce_orders;

-- 02 | Executive KPI scorecard (delivered orders only)
SELECT COUNT(*) AS delivered_orders,
       ROUND(SUM(Revenue_INR),2) AS delivered_revenue_inr,
       ROUND(SUM(Profit_INR),2) AS delivered_profit_inr,
       ROUND(AVG(Revenue_INR),2) AS average_order_value_inr,
       ROUND(100*SUM(Profit_INR)/NULLIF(SUM(Revenue_INR),0),2) AS profit_margin_pct
FROM ecommerce_orders
WHERE Order_Status='Delivered';

-- 03 | Monthly trend with month-over-month revenue change
WITH monthly AS (
  SELECT DATE_FORMAT(Order_Date,'%Y-%m') AS sales_month,
         SUM(Revenue_INR) AS revenue_inr,
         SUM(Profit_INR) AS profit_inr,
         COUNT(*) AS delivered_orders
  FROM ecommerce_orders
  WHERE Order_Status='Delivered'
  GROUP BY DATE_FORMAT(Order_Date,'%Y-%m')
)
SELECT sales_month, delivered_orders, ROUND(revenue_inr,2) revenue_inr,
       ROUND(profit_inr,2) profit_inr,
       ROUND(100*(revenue_inr-LAG(revenue_inr) OVER(ORDER BY sales_month)) /
         NULLIF(LAG(revenue_inr) OVER(ORDER BY sales_month),0),2) AS revenue_mom_pct
FROM monthly ORDER BY sales_month;

-- 04 | Category contribution and profitability
SELECT Category, COUNT(*) AS orders,
       ROUND(SUM(Revenue_INR),2) revenue_inr,
       ROUND(SUM(Profit_INR),2) profit_inr,
       ROUND(100*SUM(Profit_INR)/NULLIF(SUM(Revenue_INR),0),2) margin_pct
FROM ecommerce_orders WHERE Order_Status='Delivered'
GROUP BY Category ORDER BY revenue_inr DESC;

-- 05 | Regional performance
SELECT Region, COUNT(*) orders, ROUND(SUM(Revenue_INR),2) revenue_inr,
       ROUND(SUM(Profit_INR),2) profit_inr
FROM ecommerce_orders WHERE Order_Status='Delivered'
GROUP BY Region ORDER BY revenue_inr DESC;

-- 06 | Channel mix
SELECT Sales_Channel, COUNT(*) orders,
       ROUND(SUM(Revenue_INR),2) revenue_inr,
       ROUND(100*SUM(Revenue_INR)/(SELECT SUM(Revenue_INR)
          FROM ecommerce_orders WHERE Order_Status='Delivered'),2) revenue_share_pct
FROM ecommerce_orders WHERE Order_Status='Delivered'
GROUP BY Sales_Channel ORDER BY revenue_inr DESC;

-- 07 | Top 10 products by revenue
SELECT Product, Category, SUM(Quantity) units_sold,
       ROUND(SUM(Revenue_INR),2) revenue_inr
FROM ecommerce_orders WHERE Order_Status='Delivered'
GROUP BY Product, Category ORDER BY revenue_inr DESC LIMIT 10;

-- 08 | Customer value segmentation (simple RFM proxy)
WITH customer_metrics AS (
 SELECT Customer_ID, COUNT(*) frequency, SUM(Revenue_INR) monetary,
        DATEDIFF((SELECT MAX(Order_Date) FROM ecommerce_orders),
                 MAX(Order_Date)) recency_days
 FROM ecommerce_orders WHERE Order_Status='Delivered'
 GROUP BY Customer_ID
)
SELECT CASE
  WHEN frequency>=5 AND monetary >= (SELECT AVG(monetary) FROM customer_metrics)
    THEN 'High value'
  WHEN recency_days>150 THEN 'At risk'
  WHEN frequency>=3 THEN 'Loyal'
  ELSE 'Regular'
 END AS customer_group,
 COUNT(*) customers, ROUND(SUM(monetary),2) revenue_inr
FROM customer_metrics
GROUP BY customer_group ORDER BY revenue_inr DESC;

-- 09 | Returns and cancellations by category
SELECT Category, Order_Status, COUNT(*) order_count,
       ROUND(100*COUNT(*)/SUM(COUNT(*)) OVER(PARTITION BY Category),2) category_status_pct
FROM ecommerce_orders
GROUP BY Category, Order_Status
ORDER BY Category, Order_Status;

-- 10 | Discount vs profit review
SELECT CASE WHEN Discount_Rate=0 THEN '0%'
            WHEN Discount_Rate<=0.05 THEN '1-5%'
            WHEN Discount_Rate<=0.10 THEN '6-10%'
            WHEN Discount_Rate<=0.15 THEN '11-15%'
            ELSE '16-20%' END discount_band,
       COUNT(*) delivered_orders,
       ROUND(AVG(Profit_INR),2) avg_profit_per_order,
       ROUND(SUM(Revenue_INR),2) revenue_inr
FROM ecommerce_orders WHERE Order_Status='Delivered'
GROUP BY discount_band ORDER BY avg_profit_per_order DESC;
