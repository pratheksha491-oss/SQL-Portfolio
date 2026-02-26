/* ---------------------------------------------
for each category calc the followeing metrics:
 - how many 5 srar dog products are there?
 - how many 4 star cat products are there?
 --------------------------------------------*/
select
 category_name,
 countif(rating = 5 and product_name like '%Dog%') as dog_products_5_star,
 countif(rating = 4 and product_name like '%Cat%') as cat_products_5_star
from `wisdom_pets.products`
group by category_name