WITH geo_summary AS (
    SELECT
        location,
        AVG(purchase_amount_usd) AS avg_spend,
        AVG(previous_purchases) AS avg_loyalty,
        AVG(promo_dependency_score) AS avg_promo_dependency
    FROM customer_analytics
    GROUP BY location
)

SELECT
    location,
    ROUND(avg_spend,2),
    ROUND(avg_loyalty,2),
    ROUND(avg_promo_dependency,2),
    ROUND(
        (avg_spend * 0.45)
      + (avg_loyalty * 0.45)
      - (avg_promo_dependency * 0.10)
    ,2) AS opportunity_score
FROM geo_summary
ORDER BY opportunity_score DESC;