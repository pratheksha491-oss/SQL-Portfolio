-- Q2 : What is the total discount amount for all wholesale transactions?

WITH cte_product_discount AS (
SELECT
  sales.product_id,
  sales.quantity,
  products.retail_price * (products.wholesale_discount_percentage/100) AS discount_amount_per_unit
FROM `wisdom_pets.sales` AS sales
INNER JOIN `wisdom_pets.products` AS products
  ON sales.product_id = products.product_id
WHERE transaction_type = 'Wholesale'
)
SELECT 
  SUM(quantity * discount_amount_per_unit) AS total_discount_amount
FROM cte_product_discount;