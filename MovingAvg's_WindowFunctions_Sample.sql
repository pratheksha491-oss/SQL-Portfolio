--Moving Avg's 
 
WITH cte_monthly_sales AS (
SELECT
 DATE_TRUNC(transaction_date, MONTH) AS month_start,
 ROUND(SUM(total_amount)) AS sales
FROM `wisdom_pets.sales`
WHERE transaction_date BETWEEN '2022-01-01' AND '2022-12-31'
GROUP BY month_start
)
SELECT
  month_start,
  sales,
  ROUND(
    AVG(sales) OVER (
      ORDER BY UNIX_DATE(month_start)
      RANGE BETWEEN 92 PRECEDING AND CURRENT ROW
    )
  ) AS moving_avg_sales_3_months
FROM cte_monthly_sales;