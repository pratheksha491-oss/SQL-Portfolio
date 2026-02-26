--How many products are in the Care category with a price less tha $9?
SELECT
 COUNT(*) AS product_counts
FROM `wisdom_pets.products`
WHERE 
 category_name = 'Care'
 AND retail_price < 9;