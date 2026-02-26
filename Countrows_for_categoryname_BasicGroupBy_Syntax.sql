--Basic groupby syntax, Count rows for each category name.
SELECT
  category_name,
  COUNT(*) AS record_count
FROM `wisdom_pets.products`
GROUP BY category_name
ORDER BY category_name;
