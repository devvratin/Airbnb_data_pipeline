SELECT 
    "listing_id",
    "host_id",
    "property_type",
    "room_type",
    "bedrooms",
    "city",
    "accommodates",
    "country",
    "bathrooms",
    "price_per_night",
    {{ tags('"price_per_night"') }} as "price_category",
    "created_at"
FROM {{ ref('bronze_listings')}}
