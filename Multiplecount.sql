--multiple count func are also possible
SELECT
 COUNT(*) AS record_count,
 COUNT(rating) AS rating_count,
 COUNT(DISTINCT category_name) AS unique_rating_count, 
 COUNT(DISTINCT rating) AS unique_rating_count, 
FROM `wisdom_pets.products`;