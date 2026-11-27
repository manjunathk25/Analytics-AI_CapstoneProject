-- Calculate category-wise revenue contribution
SELECT
    category,
    COUNT(booking_id) AS total_bookings,
    SUM(amount_inr) AS category_revenue,
    SUM(SUM(amount_inr)) OVER () AS total_revenue,
    ROUND(
        SUM(amount_inr) * 100.0 /
        SUM(SUM(amount_inr)) OVER (),
        2
    ) AS revenue_contribution_pct
FROM bookings
GROUP BY category
ORDER BY revenue_contribution_pct DESC;