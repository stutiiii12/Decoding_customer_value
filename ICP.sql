SELECT
    'Gender' AS profile_dimension,
    gender AS profile_value,
    COUNT(*) AS customers
FROM customer_analytics
WHERE customer_segment = 'VIP'
GROUP BY gender

UNION ALL

SELECT
    'Payment Method',
    payment_method,
    COUNT(*)
FROM customer_analytics
WHERE customer_segment = 'VIP'
GROUP BY payment_method

UNION ALL

SELECT
    'Category',
    category,
    COUNT(*)
FROM customer_analytics
WHERE customer_segment = 'VIP'
GROUP BY category

UNION ALL

SELECT
    'Frequency',
    frequency_of_purchases,
    COUNT(*)
FROM customer_analytics
WHERE customer_segment = 'VIP'
GROUP BY frequency_of_purchases

UNION ALL

SELECT
    'Subscription',
    subscription_status,
    COUNT(*)
FROM customer_analytics
WHERE customer_segment = 'VIP'
GROUP BY subscription_status

ORDER BY profile_dimension, customers DESC;