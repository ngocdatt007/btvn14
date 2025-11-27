use sakila;
use sakila;
SELECT 
    customer_id,
    SUM(amount) AS total_payment
FROM payment
GROUP BY customer_id;
