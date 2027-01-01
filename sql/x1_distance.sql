SELECT
      CASE 
          WHEN distance_km < 1.0 Then 'under 1.0'
          when distance_km <=1.5 then '1.0 to 1.5'
          Else 'Over 1.5'
      End AS distance_bucket,
      count(*) AS orders ,
    100.0 * AVG(CASE WHEN delivery_minutes <= 10 THEN 1.0 ELSE 0.0 END) as complainces  

from orders_clean
GROUP BY distance_bucket
ORDER BY distance_bucket