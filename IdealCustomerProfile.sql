SELECT
    customer_segment,
    subscription_status,
    payment_method,
    frequency_of_purchases,
    COUNT(*) AS customers,
    ROUND(AVG(previous_purchases),2) AS avg_loyalty,
    ROUND(AVG(customer_value_score),2) AS avg_customer_value
FROM customer_analytics
GROUP BY
    customer_segment,
    subscription_status,
    payment_method,
    frequency_of_purchases
ORDER BY avg_customer_value DESC;