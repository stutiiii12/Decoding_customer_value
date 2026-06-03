SELECT
    location,
    COUNT(*) AS customers,
    ROUND(AVG(purchase_amount_usd),2) AS avg_spend,
    ROUND(AVG(previous_purchases),2) AS avg_loyalty,
    ROUND(AVG(promo_dependency_score),2) AS avg_promo_dependency,
    ROUND(AVG(customer_value_score),2) AS avg_customer_value
FROM customer_analytics
GROUP BY location
ORDER BY avg_customer_value DESC;