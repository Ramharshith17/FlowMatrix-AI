# Power BI 4-Page Dashboard Build Guide

## Overview
This document provides complete instructions for creating the 4-Page interactive Power BI Dashboard for **Logistics Delivery Delay & Courier Performance Analytics**.

---

## 1. Design System & Theme Settings

### Color Palette (Strict 5-Color Theme)
- **Primary Navy Blue**: `#1B3A6B` (Page header, KPI labels, navigation, primary chart titles)
- **Success / On-Time Teal**: `#0F6E56` (On-time bars, excellent badges, low delay indicator)
- **Warning Amber**: `#B8730A` (Moderate delays, monitor status, medium risk)
- **Critical Red**: `#A32D2D` (High delay alerts, delayed segment, SLA breach indicators)
- **Canvas Background**: `#F7F7F7` (Clean, off-white background across all 4 pages)
- **Card Background**: `#FFFFFF` with 10% subtle drop shadow and 4px border radius.

### Typography
- Font Family: **Segoe UI** throughout all visuals.
- KPI Values: **24–26pt Bold**
- Headings & Titles: **14–16pt Bold (#1B3A6B)**
- Data Labels: **9–10pt Regular/Bold**

---

## 2. Data Loading & Data Model Relationships

1. Open **Power BI Desktop**.
2. Click **Get Data -> Text/CSV** and load:
   - `data/processed/featured_logistics.csv` (Fact Table)
   - `data/processed/courier_scores.csv` (Dimension / Summary)
   - `data/processed/predictions.csv` (ML Inferences Fact)
   - `data/processed/feature_importance.csv` (ML Insights)
3. Model Relationships:
   - Connect `featured_logistics[delivery_id]` **1-to-1** with `predictions[delivery_id]`.
   - Connect `courier_scores[delivery_partner]` **1-to-Many** with `featured_logistics[delivery_partner]`.

---

## 3. Global Slicers & Sync Across Pages
Add a left-hand navigation sidebar (width: 180px) on every page with:
- **Delivery Partner** (Dropdown / Multi-select)
- **Region** (Vertical List)
- **Delivery Mode** (Buttons / Pills)
- **Weather Condition** (Dropdown)
- **Month** (`month_name` slicer)
*Enable **Sync Slicers** (View -> Sync Slicers) across all 4 pages for seamless cross-filtering.*

---

## 4. Detailed Page-by-Page Visual Layout

### Page 1: Executive Overview (Network Health & SLA Tracking)
- **Header**: Navy banner (`#1B3A6B`) - Title: *Logistics Operational Performance Overview*
- **Top Row (5 KPI Cards)**:
  1. *Total Deliveries*: `25,000` (Navy `#1B3A6B`)
  2. *On-Time Delivery %*: `73.32%` (Teal `#0F6E56`)
  3. *Network Delay Rate %*: `26.68%` (Red `#A32D2D`)
  4. *Avg Delay Duration*: `2.94 hrs` (Amber `#B8730A`)
  5. *Avg Customer Rating*: `3.67 / 5.0` (Navy `#1B3A6B`)
- **Visual 1 (Line Chart)**: *Monthly Delivery Performance Trend*
  - X-Axis: `month_name` (Jan - Dec)
  - Line 1: `[On_Time_Pct]` (Teal `#0F6E56`, 2.5px)
  - Line 2: `[Delay_Rate]` (Red `#A32D2D`, dashed)
- **Visual 2 (100% Stacked Bar)**: *On-Time vs Delayed Split by Month*
  - On-Time (Teal `#0F6E56`) vs Delayed (Red `#A32D2D`) with data labels.
- **Visual 3 (Clustered / Bar Chart)**: *Delay Rate by Delivery Mode (%)*
  - Express (73.8%), Same Day (32.5%), Two Day (0.4%), Standard (0.0%).
- **Visual 4 (Dynamic Insight Card)**:
  - DAX: `[Max_Delay_Region_Insight]`

---

### Page 2: Courier Intelligence & SLA Governance
- **Header**: Navy banner - Title: *Courier Performance Benchmarking & Scoring*
- **Top Row (5 KPI Cards)**:
  1. *Top Courier*: `Delhivery` (Score: 74.9)
  2. *Lowest Performer*: `Xpressbees` (Score: 71.8)
  3. *Avg Courier Score*: `73.3 / 100`
  4. *Lowest Delay Rate*: `Delhivery (23.55%)`
  5. *Highest Avg Delay*: `Ekart (3.04 hrs)`
- **Visual 1 (Scatter Quadrant Plot)**: *Courier Risk vs Duration Matrix*
  - X-Axis: `Delay Rate %` | Y-Axis: `Avg Delay Hours` | Bubble Size: `Total Orders`
  - 4 Quadrants: Top-Right (Critical), Top-Left (Monitor), Bottom-Right (Watch), Bottom-Left (Good).
- **Visual 2 (Horizontal Bar)**: *Courier Score Ranking (0–100)*
  - Delhivery (74.9), Fedex (74.7), DHL (73.7), Ecom Express (73.4), Blue Dart (73.2), Amazon (72.8), Shadowfax (72.8), Ekart (72.7), Xpressbees (71.8).
- **Visual 3 (Interactive Table)**:
  - Columns: `Partner`, `Total Orders`, `On-Time %`, `Delay %`, `Avg Delay (hrs)`, `Avg Rating`, `Score`, `Status`.
  - Conditional formatting on Status column.

---

### Page 3: Root Cause, Weather & Risk Matrix
- **Header**: Navy banner - Title: *Root Cause Analysis & Regional Bottlenecks*
- **Visual 1 (Horizontal Bar)**: *Delay Rate by Weather Condition (%)*
  - Stormy (41.5%), Rainy (37.4%), Foggy (30.3%), Clear (17.4%), Hot (17.1%), Cold (16.0%).
- **Visual 2 (Matrix Heatmap)**: *Package Type × Region Delay Rate Heatmap (%)*
  - Rows: `package_type` | Columns: `region` | Values: `Delay Rate %` (Color Gradient Teal -> Red).
- **Visual 3 (Bar Chart)**: *Delay Reason Attribution*
  - Severe Weather (36.8%), Priority/Capacity (34.2%), Long Haul (18.1%), Heavy Cargo (10.9%).
- **Bottom Section (4 Styled Recommendation Cards in 2x2 Grid)**:
  1. **Re-engineer Express SLA Routing**: Reconfigure Express mode routing in high-density corridors.
  2. **Severe Weather Contingency Buffers**: Dynamically inject 3.5h SLA buffers during Stormy/Rainy forecasts.
  3. **High-Risk Courier Reassignment**: Reallocate West/South regional volume from Xpressbees & Shadowfax to Delhivery/Fedex.
  4. **Heavy Cargo Vehicle Shift**: Migrate packages >30kg from bikes to EV vans/trucks.

---

### Page 4: Predictive Delivery Risk (Machine Learning Integration)
- **Header**: Navy banner - Title: *Proactive AI Delay Forecasting (Random Forest Engine)*
- **Top Row (4 KPI Cards)**:
  1. *Model Accuracy*: `89.44%`
  2. *ROC-AUC Score*: `0.9654`
  3. *Predicted High-Risk Orders*: `4,600+`
  4. *Delay Prevention Opportunity*: `~35% SLA Save`
- **Visual 1 (Horizontal Bar)**: *Feature Importance Ranking*
  - Delivery Mode (34.2%), Expected Time (26.4%), Distance (14.0%), Weather (12.2%), Weight (5.1%).
- **Visual 2 (Donut / Pie Chart)**: *Predicted Risk Category Breakdown*
  - High Risk (18.4%), Medium Risk (8.3%), Low Risk (73.3%).
- **Visual 3 (Detail Table)**: *Top 20 Predicted High-Risk Active Shipments*
  - Columns: `Delivery ID`, `Partner`, `Region`, `Mode`, `Weather`, `Delay Probability %`, `Predicted Risk`.

---

## 5. Troubleshooting & Visual Performance Audit Guide

### A. Resolving Blank / Empty Charts on Page 3:
1. **Check Slicer Interactions**:
   - Select any slicer visual on the page.
   - Go to **Format** ribbon tab -> click **Edit Interactions**.
   - Ensure the weather chart and delay reason donut icons are set to **Filter** (funnel icon) and NOT **None** (crossed circle).
2. **Verify Field Mappings in Fields Pane**:
   - **Weather Chart**: X-Axis / Values must map to `featured_logistics[weather_condition]` and Measure `[Delay_Rate]`.
   - **Delay Reason Donut**: Legend must map to `featured_logistics[delay_reason]` and Values must map to `[Total Orders]`.
   - **Heatmap Matrix**: Rows = `featured_logistics[package_type]`, Columns = `featured_logistics[region]`, Values = `[Delay_Rate]`.

### B. Resolving Empty Visuals on Page 4:
1. **Load `feature_importance.csv` Separately**:
   - Go to **Home** -> **Get Data** -> **Text/CSV** -> select `data/processed/feature_importance.csv`.
   - In Power Query Editor (**Transform Data**), confirm the columns are: `feature` (Text) and `importance` (Decimal Number / Percentage).
   - In the Bar Chart visual:
     - Y-Axis = `feature_importance[feature]`
     - X-Axis = `feature_importance[importance]`
2. **Proactive Risk Donut & Table**:
   - Ensure `predictions.csv` is loaded and connected via `delivery_id` to `featured_logistics`.
   - Donut Chart: Legend = `predictions[predicted_risk]`, Values = `Count of delivery_id`.

### C. Visual Diagnostics via Performance Analyzer:
1. Go to the **View** ribbon tab -> check **Performance Analyzer**.
2. Click **Start recording** -> **Refresh visuals**.
3. Expand each visual item to verify execution times and ensure 0 DAX or relationship errors occur across all 4 pages.

