-- Q1: What is the average transaction size for wholesale and retail transation types split by customer VIP status?

WITH cte_transaction_size AS (
SELECT
 sales.transaction_type,
 sales.transaction_id,
 customers.vip_customer_flag,
 SUM(sales.total_amount) AS transaction_size
FROM `wisdom_pets.sales` AS sales
INNER JOIN `wisdom_pets.customers` AS customers
  ON sales.customer_id = customers.customer_id
GROUP BY
  sales.transaction_type,
  sales.transaction_id,
  customers.vip_customer_flag
)
SELECT
  transaction_type,
  vip_customer_flag,
  AVG(transaction_size) AS avg_transaction_size
FROM cte_transaction_size
GROUP BY
  transaction_type,
  vip_customer_flag;