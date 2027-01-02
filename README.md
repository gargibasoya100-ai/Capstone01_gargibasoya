# Capstone1_Blinkit_gargibasoya

**Part A : Clean Data and the Baseline**

## A1 : Clean the data -> clean.py

## A2 : KPI card->
# SLA Compliance for regional operations review

# KPI : SLA Compliance 

*Space: Sales Analytics*

|  |  |
| --- | --- |
| **Status** | IN REVIEW |
| **Owner** | Gargi Basoya, Analytics team |
| **Requested by** | Operation Director |
| **Labels** | kpi , calculation table |

# Business need

The Operation Director needs to see Mumbai’s and Bangaluru’s orders failing to be delivered within 10 minutes  so that he can know which dark store is causing the misses .

KPI definition

| **Part** | **Definition** |
| --- | --- |
| **Name** | (On time) SLA compliance for regional operation |
| **Question it answers** | Are we consistently meeting the on time delivery promise to customers , What share of order that took longer time than allowed in SLA window. |
| **Formula** | (COUNT of delivered order {delivery time \<= 10.0 min} ÷ Total count of delivered orders) \* 100 |
| **Counted on** | delivered orders only ( cancelled , returned or in transit orders are exclude from whole formula) |
| **Cut by** | Dark Store, (Peak vs. Off-Peak), Day of Week, Day-part |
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

  **# Why we chose to PUBLISH \<=10.0 min  ?**

In \<=10.0 min ; We are considering the deliveries done under the 10 min itself and at exact at 10 min itself , which in precise we mean delivery is done under SLA window.

While \<10.0 min consider deliveries only done under 10 mins while excluding the once done exactly at 10 .
 ## A3 : Baseline in SQL -> sql/A3.Baseline_in_SQL.sql
 ## A4 : Stakeholders ->
# Stakeholders Tracker

# Interest vs Influence Grid

| **Interest × Influence Grid** | **LOW INFLUENCE** | **HIGH INFLUENCE** |
| --- | --- | --- |
| HIGH | keep informed - Dark- store Managers | manage closely - Regional operations director - City operational heads |
| LOW | monitor - Data team | keep satisfied - Finance |

# stakeholder tracker\[Ask/ Need/Build\]

| **Stakeholder** | **Ask** | **Need** | **Build** |
| --- | --- | --- | --- |
| Regional operation director | Give me a weekly compilation of delayed orders | Identify the underperforming stores early so they can take action upon it | Weekly reports highlighting the top bottleneck patterns for the delay |

Regional operation director needs to review the weekly store-level delay compliances so that he can intervene early to keep regional delivery SLAs and margins on target.

## Part B : Segment and Diagnose 

# B1 : By time of day, SQL -> SQL/B1_BY_time_of_day.sql , Compliance is highest during Miday at 89.9402% and lowest during Evening at 68.1102%.
# B2 : By dark-store cluster, SQL -> SQL/B2_BY_dark_store_cluster.sql 
# B3 : By category , pandas -> analysis.py 

#**Survives** : Outside evenings both categories survives well. 

#**Weakness**: Category 'Fruits & Vegetables' in Mumbai survives and in evening both remains weakness .
# B4 : Top 3 bottleneck pattern -> 
 | Rank | Family | Segment | Orders | Compliance (%) | Excess Late Orders |
|---:|---|---|---:|---:|---:|
| 1 | Day-part | Evening | 7,620 | 71.17% | 997.27 |
| 2 | Cluster | Whitefield | 2,544 | 75.12% | 232.46 |
| 3 | City × Category | Mumbai × Fruits & Vegetables | 2,035 | 75.18% | 184.60 |

#**Day-part** : Most SLAs are being missed in the evening causing a compliance drop to 71.17%.

#**Hypothesis** : Misses must be because of the unmeasured factors ( such as distance , bucket-size , packing time).

#**Cluster** : Whitefield dropping compliance to 75.12% .

#**Hypothesis **: Misses must be due to the longer distance .

#**City × Category** : In Mumbai , specifically category of Fruits & Vegetables drops to 75.18%. 

#**Hypothesis** : Misses must be due to the category item shortages or bucket -size.

# B5 : Evidence check -> analysis.py

## Part C : Dashboard Specification 

# C1 : Five worksheets -> dashboard_spec.md
# C2 : Interactivity -> dashboard_spec.md
# C3 : Layout and refresh -> dashboard_spec.md

## Part D : A1 -Assisted Analysis with verification
# D1 : First - read prompt ->
Task: write a python code for the first inspect audit of csv file named orders_raw (no cleaning).
Context : I am currently in google colab , here this is the sample 5 rows 

|index|order_id|customer_id|store_id|city|order_ts|category|items|order_value_inr|distance_km|delivery_minutes|status|
|---|---|---|---|---|---|---|---|---|---|---|---|
|0|QC109776|C1415|S07|Mumbai |2026-11-15 21:44:11|Fruits & Vegetables|5|200|1.53|11.9|delivered|
|1|QC104056|C3278|S16|Bengaluru|2026-11-07 16:34:52|Fruits & Vegetables|9|690|1.68|8.2|delivered|
|2|QC112240|C2507|S02|Mumbai|2026-11-18 23:30:36|Ice Cream & Frozen|7|605|1.38|4.2|delivered|
|3|QC102121|C2437|S06|Mumbai |2026-11-05 08:58:40|Fruits & Vegetables|7|675|0.98|6.3|delivered|
|4|QC109577|C2650|S03|Mumbai |2026-11-15 09:45:42|Snacks & Beverages|4|345|0.54|6.6|delivered|

-read if there is duplicates
- read if there is different text or mispelled for any column.
  
constraints :use only the listed columns; compute everything with code; list assumptions instead of guessing; say when a number cannot be computed

Format : rows, columns, date range; column profile; quality issues; three headline numbers with the code used; questions for the data owner .

# D2 :Audit a draft : 

| Quoted claim | Correct statement / figure | Proof code | Error type |
| :--- | :--- | :--- | :--- |
| 20,702 orders from 2 to 29 November 2026 | 20432 | len(orders_raw)” len(orders_clean) | uncleaned |
| Mumbai delivered 3,380 orders | replace with exact Mumbai and delivered count from orders_clean.csv | len(deliv[deliv['city']=='Mumbai']) | misspelled , excess spaces |
| Avg customer satisfaction 4.2/5 | cannot compute , rating unavailable | - | missing field |
| Avg 7.7 min means almost all on time | average hides the SLA misses [delivery<=10.0 min] | orders_clean['delivery_minutes'].mean() | mean ignore the metric of SLA includes all the delivery_time |
| Fastest delivery 1.0 min record | check if after cleaning if 1.0min is still 1.0min | orders_raw['delivery_minutes'].min();orders_clean['delivery_minutes'].min() | due to uncleaned rows. |
| Compliance fell from 86.5% in week 1 to 81.3% in week 4, a 12-point drop | 86.5 - 81.3 is 5.2 % points , not 12 | 86.5 - 81.3 | Arithmatic error |
| Late deliveries are caused by a shortage of riders | can’t be said , due to unavailability of information | - | information unavailable |
| Delays are skyrocketing everywhere, so the worst cluster should be closed | SLA varies by city/cluster/day-part; target specific bottlenecks instead of blanket closure | joined_df.groupby('cluster') | overgeneralzation |

 # D3 Reuseable pipeline : pipeline.py
 
 ## Part E : Decision , Explainer , Extension and Quality
 # E1 : Decision memo ->
 
For: Operations Director·
**From:**Analytic team · **Data:**order_raw.csv

## Decision Required
Approve a targeted SLA-recovery window - focused on daily batch monitoring,which should be done by category/day-part audits , and cluster-level triage and authorize refresh of the SQL/pandas pipeline to have a better overview to lock the staffing changes.

## What we found
Overall SLA compliance is 81.534% , lacking back by 8.466 percentage points to meet our target benchmark of 90.0% SLA . Three patterns stand out across the diagnostic.
- Weekly **fluctuation:**compliance fell across the whole month weekly from 82.85%, 81.21%, 79.17%, 78.36% from week first to fourth while having target as 90.0% SLA target (Cause Unknown).
- Day-part performance dip : While most intervals sit near 88%-90.45% , performance drip during the evening part compliance as 69.31%,67.79% and 66.94% against the 90.0% SLA target .
- Category & cluster skew : Fruits & Vegetables stands at 77.47% against the 90.0% SLA target 

## Evidence
| Pattern | Observed Numbers | Benchmark |
| :--- | :--- | :--- |
| Weekly SLA trend | 82.85% -> 81.21% -> 79.17% -> 78.36% | 90.0% SLA target |
| Day-part SLA trough | 69.31%, 67.79%, 66.94% lows (vs. 88.08%–90.45% range) | 90.0% SLA target |
| Category & cluster view | Fruits & Vegetables at 77.47%; overall KPI 81.534% | 90.0% SLA target |

## Recommendation
- Audit the workflow : the 66.94% -69.31% window and fruits& vegetables handling in dark-stores .Owner: dark-store manager
- Rerunning of the pipeline.py for having numerical indifference to have clear insight of the situation .Owner : Data Analytics lead

## Next steps
- Maintain daily refresh rather than real-time streaming and having understand the internal causes for delay of the deliveries in clusters and by categories.

## Limits
.-The data doesn’t shows exact order count by evening , compliances and per-cluster SLA rates from the csv order_raw are not verified.

# E2 EXplainer :
## For Dark-store Managers
# "84% compliance"
 As we have overall compliance of 84% means out of 100 orders 84 orders are under SLA window and means simple hit -rate for our promise : it tells us how often customers got what we promised , not how fast the quickest rider/driver was . 
# Why an average under 8 minutes does not answer the promise
 An average treats fast and slow orders as if they cancel out , they cancel outs the extreme vaues like delivery minutes greater than 10 as well , which is considered as late order.
 # What a 95% interval tells you:
 It is not a goal to hit 95 of 100 orders. It is a realistic range around our current compliance rate based on the orders we have sampled—so if the whole band stays below our target, the miss is real rather than luck.
 # E3 Extension:  (X1 , distance ) -> SQL/x1_distance.sql
 # E4 AI -use log:
 ## E4: AI-Use Log



| Tool | Task | Prompt Summary | What It Got Wrong | What You Changed |
| :--- | :--- | :--- | :--- | :--- |
| Chat gpt| D1 First-read prompt | prompt for making function for first read |Initially used any columns | gave the sample table of five rows |
|Chat Gpt| D3 Reusable pipeline |prompt for making function for data cleaning, check , summarize   | Initially had problem in city cleaning , and in computing compliances  | Kept only verified text for city , gave it SLA window to compute compliance |
| Gemini | E1 Decision Memo | Draft and review E1 memo under 400 words | Initially included unverified wording/placeholder owners and missed formatting rules | Kept only verified numbers, matched weekly trend to Tableau (`82.85%` -> `78.36%`), added `Owner` and `Due Date` |
| Gemini | E2 Manager Explainer | Explain 84% compliance, <8 min average, and 95% interval in plain English | Needed tighter wording and clarity that a 95% interval is not a 95% target | Rewrote in my own words under 200 words and corrected the 95% interval explanation |
| Gemini | E3 Extension (X1) | Write SQL `CASE WHEN` syntax for `distance_km` buckets | Used a generic cluster name placeholder before verification | Verified actual table/cluster names locally and pasted real SQLite outputs |

### Validation Note
- **Sources:** `order_raw.csv`, `pipeline.py` outputs, SQLite query outputs, and the published Tableau Public dashboard (`blinkit_sla_diagnostic`).
- **AI Usage:** Used Gemini & Chat Gpt to structure Markdown deliverables, check SQL `CASE WHEN` syntax.
- **Manual Checks:** Verified weekly SLA values (`82.85%` to `78.36%`), overall SLA (`81.534%`), day-part dips (`66.94%–69.31%`), and `Fruits & Vegetables` (`77.47%`) directly against Tableau and local runs.
- **Changes Made:** Corrected in between prompt in D1, D3 by giving the lacking information , E1 weekly numbers, fixed the E2 95% interval definition,  and added text-only and converting text into .md deliverables to `README.md`.
  

 
  
