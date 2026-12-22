SELECT
    booking_id,
    customer_id,
    travel_id,
    CAST(booking_date AS DATE) AS booking_date,
    CAST(travel_date AS DATE) AS travel_date,
    TRIM(source_city) AS source_city,
    TRIM(destination_city) AS destination_city,
    UPPER(TRIM(travel_type)) AS travel_type,
    UPPER(TRIM(booking_status)) AS booking_status,
    CAST(booking_amount AS DECIMAL(10,2)) AS booking_amount
FROM RAW.PUBLIC.TRAVEL_BOOKINGS