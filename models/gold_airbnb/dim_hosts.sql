SELECT
    host_id,
    NVL( host_name, 'Anonymous') AS host_name,
    is_superhost,
    created_at,
    updated_at
FROM
    DBT_DEV_DB.SILVER_AIRBNB.stg_hosts