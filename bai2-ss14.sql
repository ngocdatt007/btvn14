	use sakila;
    SELECT
    payment_id,
    customer_id,
    amount,
    SUM(amount) OVER (PARTITION BY customer_id) AS total_payment_per_customer,
    AVG(amount) OVER (PARTITION BY customer_id) AS avg_payment_per_customer,
    CASE
        WHEN amount > AVG(amount) OVER (PARTITION BY customer_id) THEN 'Trên trung bình'
        ELSE 'Dưới trung bình'
    END AS payment_level
FROM payment;
