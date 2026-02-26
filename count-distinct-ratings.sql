--How many unique rating values are there?
SELECT
COUNT(DISTINCT rating) AS unique_ratings
FROM `wisdom_pets.products`;
