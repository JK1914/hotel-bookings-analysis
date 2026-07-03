SELECT 
    hotel,
    arrival_date_year,
    arrival_date_month,
    CASE 
        WHEN adults > 0 AND (children > 0 OR babies > 0) THEN 'Family'
        ELSE 'Solo/Couple'
    END AS guest_category,
    ROUND(AVG(adr), 2) AS avg_price,
    SUM(is_canceled) AS total_canceled_count,
    COUNT(*) AS total_bookings_count,
    AVG(days_in_waiting_list) AS avg_waiting_days
FROM hotel_bookings
GROUP BY 
    hotel, 
    arrival_date_year, 
    arrival_date_month, 
    guest_category