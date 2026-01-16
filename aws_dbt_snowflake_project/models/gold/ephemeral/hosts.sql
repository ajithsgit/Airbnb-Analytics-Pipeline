with hosts AS
(
    select
        HOST_ID,
        HOST_NAME,
        HOST_SINCE,
        IS_SUPERHOST,
        RESPONSE_RATE_QUALITY,
        CREATED_AT AS HOST_CREATED_AT
    FROM
        {{ref('OBT')}}
)
select * from hosts