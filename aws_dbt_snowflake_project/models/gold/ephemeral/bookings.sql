
with bookings AS
(
    select
        BOOKING_ID,
        BOOKING_DATE,
        BOOKING_STATUS,
        CREATED_AT
    FROM
        {{ref('OBT')}}
)
select * from bookings