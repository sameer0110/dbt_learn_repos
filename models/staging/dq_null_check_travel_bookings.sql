{{ config(
    materialized='table',
    database='RAW',
    alias='DQ_NULL_CHECK_TRAVEL_BOOKINGS'
) }}

WITH dq_check AS (

    {{ check_nulls(ref('stg_travel_booking'), ['booking_id', 'customer_id', 'travel_id']) }}

)

SELECT *
FROM dq_check
WHERE null_check_status = 'FAIL'