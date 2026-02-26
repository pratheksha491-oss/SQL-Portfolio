--round the avg wholesale discount percentage 
SELECT
 ROUND(
  AVG(wholesale_discount_percentage),
  2
 )AS rounded_avg_discount
FROM `wisdom_pets.products`;