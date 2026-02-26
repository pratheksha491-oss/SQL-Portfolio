SELECT
 category_name,
 COUNT(*) AS record_count
FROM `wisdom_pets.products`
WHERE retail_price < 10
GROUP BY category_name
ORDER BY category_name;