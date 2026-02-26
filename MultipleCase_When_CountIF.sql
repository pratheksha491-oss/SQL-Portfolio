-- Multiple CASE WHEN and COUNT IF
SELECT
 category_name,
 AVG(
     CASE 
        WHEN product_name LIKE '%Dog%'
            THEN rating
        ELSE NULL
      END
    ) AS avg_dog_rating,
  AVG(
      CASE 
         WHEN product_name LIKE '%Cat%'
             THEN rating
          ELSE NULL
      END
    ) AS avg_cat_rating,
    COUNTIF(product_name LIKE '%Dog%') AS dog_product_count,
    COUNTIF(product_name LIKE '%Cat%') AS cat_product_count
FROM `wisdom_pets.products`
WHERE rating IS NOT NULL 
GROUP BY category_name
ORDER BY category_name;