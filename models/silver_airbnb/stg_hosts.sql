WITH src_hosts AS ( 
    SELECT
*
FROM
       DBT_DEV_DB.BRONZE_AIRBNB.SRC_HOSTS
)
SELECT
id AS host_id,
NAME AS host_name, is_superhost, created_at, updated_at
FROM
src_hosts