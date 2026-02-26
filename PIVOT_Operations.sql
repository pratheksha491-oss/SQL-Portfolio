-- PIVOT OPERATOR , CTE : COMMON TABLE EXPRESSION
WITH cte_pivot_data AS (
SELECT
    category_name,
    CASE
      WHEN product_name LIKE '%Dog%' THEN 'Dog'
      WHEN product_name LIKE '%Cat%' THEN 'Cat'
      ELSE 'Other'
    END AS segment_name,
    AVG(rating) AS avg_rating,
    COUNT(*) AS product_count
FROM `wisdom_pets.products`
GROUP BY 
  category_name,
  segment_name
ORDER BY
  category_name,
  segment_name
)--Defining the pivot data is done still here.
SELECT * FROM cte_pivot_data
PIVOT(--now passing the data to the pivot operator is done.
  MAX(avg_rating) AS avg_rating,
  MAX(product_count) AS product_count
  FOR LOWER(segment_name) IN (
    'dog','cat','other'
  )
);