SELECT
    customer_segment,
    COUNT(*) AS customers,
    ROUND(AVG(age),2) AS avg_age,
    ROUND(AVG(purchase_amount_usd),2) AS avg_spend,
    ROUND(AVG(previous_purchases),2) AS avg_previous_purchases,
    ROUND(AVG(review_rating),2) AS avg_rating,
    ROUND(AVG(promo_dependency_score),2) AS avg_promo_dependency
FROM customer_analytics
GROUP BY customer_segment
ORDER BY avg_previous_purchases DESC;