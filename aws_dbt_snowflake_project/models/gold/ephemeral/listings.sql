with listings AS
(
    select
        BOOKING_LISTING_ID,
        PROPERTY_TYPE,
        ROOM_TYPE,
        CITY,
        COUNTRY,
        PRICE_PER_NIGHT_TAG,
        LISTING_CREATED_AT
    FROM
        {{ref('OBT')}}
)
select * from listings