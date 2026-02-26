--assign a segment nae for cat/dog products 
SELECT
 product_id,
 product_name,
 CASE 
     WHEN product_name LIKE '%Cat%' THEN 'Cat'
     WHEN product_name LIKE '%Dog%' THEN 'Dog'
     ELSE 'Other'
  END AS segment_name   
FROM `wisdom_pets.products`
ORDER BY segment_name;