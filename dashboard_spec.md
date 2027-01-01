# Quick-Commerce SLA Diagnostic — Dashboard Specification

## Overview
- Platform: Tableau Public
- Workbook Title: blinkit_sla_diagnostic (published under account Gargi Basoya)
- Canvas Size: 1200 x 768 pixels (fixed custom layout)
- SLA Target Threshold: 90.0% (0.90)

## C1: Five worksheets (Worksheet Specifications) 
| Sheet | Role | Dimensions / Measures & Encoding | Target / Threshold Rule |
| :--- | :--- | :--- | :--- |
| Sheet 1 | Overall SLA compliance KPI | Single text representing overall SLA compliance % (81.534% in current view) | Evaluated against 90.0% SLA target |
| Sheet 2 | Weekly SLA compliance trend | Order week on Columns; SLA Compliance % on Rows (line chart) | Reference line at 0.90 (Target: 90%)|
| Sheet 3 | Day-part SLA compliance | hours bucket on Rows/Columns; SLA Compliance % (line/bar view) | Reference line at 0.90 (Target: 90%); |
| Sheet 4 | Underperforming cluster breakdown | Cluster and City on Rows; SLA Compliance % on Columns; City in Context filter | Top/Bottom-N filter via `top N` parameter (3-8, active 5); `SLA Target Status` color encoding (>= 0.90 green, < 0.90 red); reference line at 0.90 |
| Sheet 5 | Category SLA compliance | Category on Rows/Columns; SLA Compliance % | Reference line at 0.90 (Target: 90%) |

## C2: Interactivity (Controls, Filtering Logic, and Annotations)
- Overall Filter: `City` applied across all 5 worksheets (All, Bengaluru, Mumbai). Added to Context on Sheet 4 so cluster ranking is computed within the selected city.
- Parameter: `top N` integer parameter (allowed range 3-8, active value 5).
Document the exact proxy metric and confirm whether the final published view shows lowest-performing clusters (including Whitefield) or highest-performing ones.
- Annotations:
  - Mark annotation: Anchor to a specific cluster mark (for example, Whitefield) showing its compliance rate and percentage-point gap below 90.0%.
  - Point annotation: Anchor to a specific inflection or trough on the weekly or day-part trend with its exact compliance value.

## C3: Layout and refresh (Layout Order and Refresh Policy)
1. Header / Controls: Dashboard title aligned with `City` filter and `top N` parameter controls for immediate slicing.
2. KPI Strip: Sheet 1 placed as a compact top band so charts retain vertical height inside 1200 x 768.
3. Weekly trend line : Sheet 2 (weekly trend) and Sheet 3 (day-part breakdown) positioned to diagnose when SLA breaches peak.
4. Spatial & Catalog Breakdown: Sheet 4 (cluster ranking) and Sheet 5 (category compliance) positioned to isolate where SLA breaches concentrate.
- Refresh Cadence: Scheduled daily rather than real-time streaming, Having a refresh every second increases the cost and work meanwhile a single refresh at the end of the day would do the same thing.

