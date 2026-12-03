{% set flag =2 %}


select * from {{ ref('bronze_bookings')}}
{% if flag == 1 %}
where "nights_booked" > (select avg("nights_booked") from {{ ref('bronze_bookings')}})
{% else %}
where "nights_booked" > 10

{% endif %}