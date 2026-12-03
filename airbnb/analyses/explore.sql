-- select "price_per_night", case 
--     when "price_per_night" < 100 then 'cheap'
--     when "price_per_night" between 100 and 200 then 'moderate'
--     when "price_per_night" > 200 then 'expensive' 
    
-- end as "price_category" from {{ ref('bronze_listings')}}
select * from {{ ref('bronze_hostings')}}
