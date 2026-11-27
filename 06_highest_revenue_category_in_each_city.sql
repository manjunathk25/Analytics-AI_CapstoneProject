-- Find the highest revenue-generating category in each city
WITH category_performance AS (
    SELECT
        city,
        category,
        COUNT(booking_id) AS total_bookings,
        SUM(amount_inr) AS revenue
    FROM bookings
    GROUP BY city, category
),
ranked_categories AS (
    SELECT
        city,
        category,
        total_bookings,
        revenue,
        DENSE_RANK() OVER (
            PARTITION BY city
            ORDER BY revenue DESC
        ) AS revenue_rank
    FROM category_performance
)
SELECT *
FROM ranked_categories
WHERE revenue_rank = 1
ORDER BY city;