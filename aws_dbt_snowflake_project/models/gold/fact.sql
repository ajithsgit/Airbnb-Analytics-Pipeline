{{ config(materialized='table') }}
{% set configs =[
    {
        "table" : ref("OBT"),
        "columns": "GOLD_OBT.BOOKING_ID,GOLD_OBT.BOOKING_LISTING_ID,GOLD_OBT.HOST_ID,GOLD_OBT.TOTAL_AMOUNT,GOLD_OBT.SERVICE_FEE,GOLD_OBT.CLEANING_FEE,GOLD_OBT.ACCOMMODATES,GOLD_OBT.BEDROOMS,GOLD_OBT.BATHROOMS,GOLD_OBT.PRICE_PER_NIGHT,GOLD_OBT.RESPONSE_RATE",
        "alias" : "GOLD_OBT"
    },
    {
        "table" : ref("listings"),
        "columns": "",
        "alias" : "GOLD_listings",
        "join_condition"  : "GOLD_OBT.BOOKING_LISTING_ID = GOLD_listings.BOOKING_LISTING_ID"
    },
    {
        "table" : ref("hosts"),
        "columns": "",
        "alias" : "GOLD_hosts",
        "join_condition"  : "GOLD_OBT.HOST_ID = GOLD_hosts.HOST_ID"
    }
] %}

SELECT 
        {{ configs[0]['columns']}}
FROM
    {% for config in configs %}
    {% if loop.first %}
        {{config.table }} as {{config.alias }}
    {%else%}
        LEFT JOIN {{ config.table}} as {{config.alias}}
        ON {{config['join_condition']}}
    {% endif%}
    {% endfor%}
    
