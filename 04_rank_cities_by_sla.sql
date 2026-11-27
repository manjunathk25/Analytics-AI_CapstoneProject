-- Rank cities by SLA breach rate
WITH city_performance AS (
    SELECT
        city,
        COUNT(booking_id) AS total_bookings,
        SUM(sla_breach_flag) AS total_breaches,
        SUM(sla_breach_flag) * 100.0 /
            COUNT(booking_id) AS breach_rate
    FROM bookings
    GROUP BY city
)
SELECT
    city,
    total_bookings,
    total_breaches,
    ROUND(breach_rate, 2) AS breach_rate,
    DENSE_RANK() OVER (
        ORDER BY breach_rate DESC
    ) AS breach_rank
FROM city_performance
ORDER BY breach_rank;