--запрос к базе , который не материализуется, но может обращаться к сущностям dbt
select
    scheduled_departure::date as scheduled_departure
    , count(*) as cancelled_flight_cnt
from 
   {{ ref('fct_flights') }} 
where departure_airport = 'MJZ'
    and status = 'Cancelled'
group by 
    1

--MJZ