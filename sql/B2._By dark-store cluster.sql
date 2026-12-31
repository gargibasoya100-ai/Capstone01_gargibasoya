with cte as (
 select *
 from dark_stores as d left join orders_clean as o on d.store_id = o.store_id)
 select cluster ,city ,sum(order_id) as total_orders , 
 SUM( case when delivery_minutes > 10 then 1 else 0 end) AS late_orders,
100.0 * AVG(CASE WHEN delivery_minutes <= 10 THEN 1.0 ELSE 0.0 END) as complainces
  from cte
  group by city, cluster;