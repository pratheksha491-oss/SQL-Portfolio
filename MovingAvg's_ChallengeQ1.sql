-- Q1 : What is the most purchased item for each customer?
-- How many units and what was the total amount of their historic top item purchase

WITH cte_customer_product_sales AS (
SELECT
  customer_id,
  product_id,
  SUM(quantity) AS total_units,
  SUM(total_amount) AS total_sales
FROM `wisdom_pets.sales`
GROUP BY
  customer_id,
  product_id
)
SELECT
  customer_id,
  product_id,
  total_units,
  total_sales
FROM cte_customer_product_sales
QUALIFY RANK() OVER (
  PARTITION BY customer_id
  ORDER BY total_units DESC
) = 1
ORDER BY customer_id;