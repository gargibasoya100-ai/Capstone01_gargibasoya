
--query for overall complainces
SELECT count(order_id ) as total_orders,
 100.0 * AVG(CASE WHEN delivery_minutes <= 10 THEN 1.0 ELSE 0.0 END) as complainces 
from orders_clean;
-- query for complainces per city
SELECT city ,
count(order_id ) as total_orders,
 100.0 * AVG(CASE WHEN delivery_minutes <= 10 THEN 1.0 ELSE 0.0 END) as complainces
from orders_clean
where delivery_minutes > 10
group by city ;

-- query for complainces per week
select 
     case
         when strftime('%W', order_ts ) = '44' then '1'
         when strftime('%W', order_ts ) = '45' then '2'
         when strftime('%W', order_ts ) = '46' Then '3'
         When strftime('%W', order_ts ) = '47' then '4'
         END as week,
       100.0 * AVG(CASE WHEN delivery_minutes <= 10 THEN 1.0 ELSE 0.0 END) as complainces
from orders_clean 
where delivery_minutes > 10
group by week
