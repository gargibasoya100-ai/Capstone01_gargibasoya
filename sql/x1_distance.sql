# SLA Compliance for regional operations review

# **KPI : SLA Compliance **

*Space: Sales Analytics*

|  |  |
| --- | --- |
| **Status** | IN REVIEW |
| **Owner** | Gargi Basoya, Analytics team |
| **Requested by** | Operation Director |
| **Labels** | kpi , calculation table |

## Business need

The **Operation Director** needs to **see Mumbai’s and Bangaluru’s orders failing to be delivered within 10 minutes ** so that **he can know which dark store is causing the misses **.

KPI definition

| **Part** | **Definition** |
| --- | --- |
| **Name** | (On time) SLA compliance for regional operation |
| **Question it answers** | Are we consistently meeting the on time delivery promise to customers , What share of order that took longer time than allowed in SLA window. |
| **Formula** | (COUNT of delivered order {delivery time \<= 10.0 min} ÷ Total count of delivered orders) \* 100 |
| **Counted on** | delivered orders only ( cancelled , returned or in transit orders are exclude from whole formula) |
| **Cut by** | Dark Store, Rider ID,  (Peak vs. Off-Peak), Day of Week, Weather Condition, Order Basket Size |
| **Target** | **90%** in every city |
| **Starting Point** | *Baseline across *19,772* delivered orders, Nov 2–29, 2026* |
| **Owner** | Operation Director · Analytics team (number) |
| **Source** | orders\_clean data, refreshed weekly by the data team |

---

## `Calculation Table`


| **Metric** | **Formula Logic** | **Sample count** | **SLA %** |
| --- | --- | --- | --- |
| **\<=10.0** | Delivered Orders\<= 10.0 min / Total Delivered | 16659/19772 | 84.25% |
| **\<10.0** | Delivered Orders\<10.0 min / Total Delivered | 16486/19772 | 83.38 |

###  **# Why we chose to PUBLISH \<=10.0 min  ?**

In \<=10.0 min ; We are considering the deliveries done under the 10 min itself and at exact at 10 min itself , which in precise we mean delivery is done under SLA window.

While \<10.0 min consider deliveries only done under 10 mins while excluding the once done exactly at 10 .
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