{{ config(materialized='incremental', unique_key='"booking_id"') }}

Select 

    "booking_id",
    "listing_id",
    "nights_booked",
    "booking_amount",
    "cleaning_fee",
    "service_fee",
    {{ multiply('"nights_booked"', '"booking_amount"', 2) }} + "cleaning_fee"+ "service_fee" as "total_booking_amount"
from {{ ref('bronze_bookings')}}
