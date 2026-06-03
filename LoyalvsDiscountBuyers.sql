SELECT
    customer_segment,
    promo_dependency_score,
    COUNT(*) AS customers,
    ROUND(AVG(previous_purchases),2) AS avg_previous_purchases,
    ROUND(AVG(customer_value_score),2) AS avg_customer_value
FROM customer_analytics
GROUP BY customer_segment, promo_dependency_score
ORDER BY avg_previous_purchases DESC;