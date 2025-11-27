use sakila;
SELECT
    payment_id,
    customer_id,
    DATE(payment_date) AS payment_day,
    amount,
    DENSE_RANK() OVER (
        PARTITION BY DATE(payment_date)
        ORDER BY amount DESC
    ) AS rank_in_day
FROM payment
ORDER BY payment_day, rank_in_day;
