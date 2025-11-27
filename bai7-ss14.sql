use sakila;
SELECT
    customer_id,
    SUM(amount) AS total_payment,
    RANK() OVER (ORDER BY SUM(amount) DESC) AS rank_by_total
FROM payment
GROUP BY customer_id
ORDER BY rank_by_total;
