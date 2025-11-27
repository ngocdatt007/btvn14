use hotelmanagement;
SELECT
    rental_id,
    customer_id,
    rental_date AS current_rental,
    LAG(rental_date) OVER (PARTITION BY customer_id ORDER BY rental_date) AS previous_rental,
    DATEDIFF(
        rental_date,
        LAG(rental_date) OVER (PARTITION BY customer_id ORDER BY rental_date)
    ) AS days_diff
FROM rental
ORDER BY customer_id, rental_date;
