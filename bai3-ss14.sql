use sakila;
SELECT
    film_id,
    title,
    rating,
    length,
    AVG(length) OVER (PARTITION BY rating) AS avg_length_per_rating,
    RANK() OVER (PARTITION BY rating ORDER BY length DESC) AS rank_in_rating
FROM film
ORDER BY rating, length DESC;
