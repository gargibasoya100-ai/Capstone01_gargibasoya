select 
      case 
          when cast( strftime('%H' , order_ts ) AS integer ) between 7 and 10 then 'Morning'
          when cast(strftime('%H' , order_ts ) AS integer ) between 11 and 14 then 'Miday'
          when cast(strftime('%H' , order_ts ) AS integer ) between 15 and 18 then 'Afternoon'
          when cast(strftime('%H' , order_ts ) AS integer ) between 19 and 21 then 'Evening'
          WHEN cast(strftime('%H' , order_ts ) AS integer ) between 22 and 23 then 'Night'
      END AS day_part,
count(order_id) aS total_orders,
SUM( case when delivery_minutes > 10 then 1 else 0 end) AS late_orders,
100.0 * AVG(CASE WHEN delivery_minutes <= 10 THEN 1.0 ELSE 0.0 END) as complainces 
from orders_clean 
group by day_part
--Compliance is highest during Miday at 89.9402% and lowest during Evening at 68.1102%.