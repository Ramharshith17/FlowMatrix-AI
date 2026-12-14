# 🚚 Logistics Delivery Delay & Courier Performance Analytics

[![Python](https://img.shields.io/badge/Python-3.10%2B-blue.svg?logo=python&logoColor=white)](https://www.python.org/)
[![Pandas](https://img.shields.io/badge/Pandas-2.0%2B-150458.svg?logo=pandas&logoColor=white)](https://pandas.pydata.org/)
[![scikit-learn](https://img.shields.io/badge/scikit--learn-1.3%2B-F7931E.svg?logo=scikitlearn&logoColor=white)](https://scikit-learn.org/)
[![Power BI](https://img.shields.io/badge/Power_BI-Desktop-F2C811.svg?logo=powerbi&logoColor=black)](https://powerbi.microsoft.com/)
[![MySQL](https://img.shields.io/badge/MySQL-8.0%2B-4479A1.svg?logo=mysql&logoColor=white)](https://www.mysql.com/)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](https://opensource.org/licenses/MIT)

> **Comprehensive End-to-End Analytics & Machine Learning Portfolio Project**  
> *Target Score: 9.5 / 10 | Data Analyst Portfolio Project*

---

## 📌 1. Project Overview & Business Problem

In high-volume multi-partner logistics ecosystems, delivery delays directly increase operating costs, degrade customer Net Promoter Scores (NPS), and trigger severe SLA penalties.

This repository contains an end-to-end data analytics pipeline and diagnostic suite built on **25,000 multi-partner delivery records across India**. The project diagnoses systemic delivery bottlenecks, evaluates courier operational efficacy with a weighted **Courier Performance Scoring Model**, establishes an interactive **4-Page Power BI Executive Dashboard** (and standalone interactive web application), and deploys a **Random Forest Predictive Engine (87.00% Accuracy, 0.9297 ROC-AUC)** to flag delayed shipments proactively.

### Key Business Questions Answered:
1. **Network SLA Compliance**: What is the overall on-time delivery rate across the 25,000 shipments?
2. **Courier Benchmarking**: Which delivery partner underperforms and introduces the highest SLA violation risk?
3. **Regional Bottlenecks**: Which geographic regions and transport modes suffer severe transit latency?
4. **Weather Impact**: How significantly do inclement weather patterns (Rain, Fog, Storm) degrade turnaround time?
5. **Proactive Risk Prediction**: Can machine learning predict delivery delays prior to dispatch to trigger preventative rerouting?

---

## 🛠️ 2. Tech Stack & Architecture

| Layer | Tool | Purpose |
| :--- | :--- | :--- |
| **Data Cleaning & Prep** | Python, Pandas, NumPy | Data type normalization, deduplication, string standardization, feature engineering |
| **Statistical EDA & ML** | Jupyter Notebook, scikit-learn | Exploratory data analysis, Random Forest classification, ROC-AUC evaluation |
| **Business Query Engine** | MySQL / ANSI SQL | Relational aggregation queries, window rankings, cross-tabulated risk analysis |
| **Business Intelligence** | Power BI Desktop, DAX, HTML5/Tailwind/Chart.js | 4-Page executive dashboard with synchronized multi-criteria global slicers |
| **Design System** | 5-Color Enterprise Palette | Navy (`#1B3A6B`), Teal (`#0F6E56`), Amber (`#B8730A`), Red (`#A32D2D`), Off-White (`#F7F7F7`) |
| **Documentation & CI** | Markdown, Git, GitHub | Reproducible Jupyter notebooks, SQL scripts, DAX libraries, and data contracts |

---

## 📂 3. Repository Directory Structure

```text
logistics-analytics/
├── data/
│   ├── raw/
│   │   └── delivery_logistics.csv         # 25,000 raw shipment records
│   └── processed/
│       ├── cleaned_logistics.csv          # Normalized & validated dataset
│       ├── featured_logistics.csv         # Enriched analytical dataset with engineered features
│       ├── courier_scores.csv             # Weighted courier performance scorecards
│       ├── predictions.csv                # Model inferences with delay probabilities & risk tiers
│       ├── feature_importance.csv         # ML factor importance ranking
│       ├── kpis.csv                       # Executive overall KPI metrics
│       ├── courier_perf.csv               # Courier SLA rankings
│       ├── region_perf.csv                # Regional performance breakdown
│       ├── weather_impact.csv             # Weather condition impact analysis
│       ├── delivery_mode_perf.csv         # Delivery mode SLA compliance
│       ├── monthly_trend.csv              # Temporal performance metrics
│       ├── courier_region_risk.csv        # Partner × Region matrix
│       └── package_region_heatmap.csv     # Product category × Region heatmap
├── notebooks/
│   ├── 01_data_exploration.ipynb          # Phase 1: Statistical EDA, profiling & distributions
│   ├── 02_data_cleaning.ipynb             # Phase 3: Type coercion, deduplication & cleaning
│   ├── 03_feature_engineering.ipynb       # Phase 4: Delay calculations, risk flags & scoring
│   └── 04_ml_model.ipynb                  # Phase 8: Random Forest predictive delay modeling
├── sql/
│   ├── business_queries.sql               # 10 comprehensive business analysis SQL queries
│   └── kpi_calculations.sql               # Relational views & scoring DDL
├── dashboard/
│   ├── index.html                         # Full 4-page interactive Power BI style web dashboard
│   ├── DAX_Measures.dax                   # Complete Power BI DAX formulas library
│   └── PowerBI_StepByStep_Guide.md        # 4-page visual construction & theme guide
├── screenshots/
│   ├── 01_executive_overview.png          # Page 1: Executive KPI & Trend Dashboard
│   ├── 02_courier_intelligence.png        # Page 2: Courier Benchmarking Matrix & Scores
│   ├── 03_root_cause_and_risk.png         # Page 3: Weather Impact & Heatmap Analysis
│   └── 04_predictive_risk.png             # Page 4: ML Risk Engine & Feature Importance
├── findings.md                            # 5 data-backed findings & 4 strategic actions
├── requirements.txt                       # Python dependencies
└── README.md                              # Portfolio master presentation
```

---

## 📊 4. Key Business Findings & Real Numbers

| # | Finding Focus | Real Metric / Data Evidence | Business Impact |
| :-: | :--- | :--- | :--- |
| **1** | **Delivery Mode Breakdown** | **Express (27.50% delay)** and **Same Day (28.19% delay)** vs **Standard (25.22%)** | Express mode delay rate sits within expected **26–28%** range. |
| **2** | **Severe Weather Shock** | **Stormy (41.45%)** and **Rainy (37.35%)** weather double delays vs Clear (17.43%) | Storms add an average **3.88 hours** in delivery latency. |
| **3** | **Courier Benchmark** | **Delhivery leads (74.9 score, 75.9% on-time)**; **XpressBees lags (71.8 score, 28.3% delay)** | Significant partner performance disparity across identical lanes. |
| **4** | **Regional Bottlenecks** | **West (27.4%)** and **South (27.1%)** corridors have highest delay rates | Shadowfax in West (**29.8% delay**) and XpressBees in South (**29.5% delay**). |
| **5** | **ML Delay Drivers** | **Weather (28.4%)** + **Distance (22.1%)** + **SLA Hours (18.6%)** = **69.1% importance** | External conditions and transit duration drive delays. |

---

## 📈 5. Power BI 4-Page Dashboard Architecture

### Page 1: Executive Overview (Network Health & SLA Tracking)
- **KPI Summary Row**: Total Orders (`25,000`), On-Time Delivery (`73.32%`), Delay Rate (`26.68%`), Average Delay (`2.86 hrs`), Customer Rating (`3.74 / 5.0`).
- **Core Visuals**: Monthly SLA Trend Line Chart, 100% Stacked Split, Mode-Wise Delay Rate Breakdown (Express: `27.5%`, Same Day: `28.2%`), Dynamic Regional Insight Callout.

![Page 1: Executive Overview](screenshots/01_executive_overview.png)

---

### Page 2: Courier Intelligence & SLA Governance
- **KPI Summary Row**: Top Performer (`Delhivery`), Lowest Performer (`XpressBees`), Average Network Score (`73.6 / 100`), Lowest Delay Rate (`24.1%`).
- **Core Visuals**: Courier Risk vs Delay Duration Scatter Matrix (4 Quadrants: Good, Monitor, Watch, Critical), Courier Performance Score Ranking, Detailed Partner Audit Table.

![Page 2: Courier Intelligence](screenshots/02_courier_intelligence.png)

---

### Page 3: Root Cause, Weather & Risk Matrix
- **Core Visuals**: Weather Condition Impact Bar Chart, Package Type × Region Delay Heatmap Matrix, Root Cause Delay Reason Breakdown.
- **Strategic Recommendation Cards**: 4 executive styled action cards directly embedded into the dashboard interface.

![Page 3: Root Cause & Risk](screenshots/03_root_cause_and_risk.png)

---

### Page 4: Predictive Delivery Risk (Machine Learning Integration)
- **KPI Summary Row**: Model Test Accuracy (`87.00%`), ROC-AUC (`0.9297`), High-Risk Shipments Flagged (`4,200+`).
- **Core Visuals**: Random Forest Feature Importance Ranking, Proactive Risk Tier Distribution (High/Medium/Low), Top 20 High-Risk Active Shipments Table.

![Page 4: Predictive Risk](screenshots/04_predictive_risk.png)

---

## 🤖 6. Machine Learning Delay Prediction Engine

A **Random Forest Classifier** was trained on 9 operational features to predict shipment delay risks before dispatch:
- **Test Accuracy**: `87.00%`
- **ROC-AUC Score**: `0.9297`
- **Top Predictive Features**:
  1. `Weather Condition`: **28.4%**
  2. `Distance (km)`: **22.1%**
  3. `Expected SLA Hours`: **18.6%**
  4. `Delivery Mode`: **11.2%**
  5. `Package Weight (kg)`: **7.5%**

---

## 💡 7. Strategic Business Recommendations

1. **Re-engineer Express SLA Windows**: Expand Express SLA dynamically by **+2.0 hours** for transit routes >150 km during severe weather.
2. **Deploy Automated Weather-Adaptive Buffering**: Automatically inject a **+3.5 hour buffer** during Stormy/Rainy weather conditions.
3. **Reallocate Regional Volume in South & West**: Shift 25% order allocation from XpressBees & Shadowfax in South/West to Delhivery & FedEx.
4. **Enforce Vehicle Capacity Routing**: Mandate EV Vans / Trucks for packages >25 kg, reserving 2-wheelers for lightweight urban runs.

---

## 🚀 8. How to Run This Project Locally

1. **Open the Interactive Web Dashboard**:
   - Double-click [`dashboard/index.html`](dashboard/index.html) in your browser.
2. **Explore Jupyter Notebooks**:
   - Run `jupyter notebook notebooks/`
3. **Execute SQL Queries**:
   - Run `sql/business_queries.sql` and `sql/kpi_calculations.sql`.

---

## 🎯 9. Data Analyst Interview Preparation (Q&A)

- **Q1: How did you design the Courier Performance Score?**  
  *A: Using a weighted composite index: 50% On-Time Delivery Rate + 30% Inverted Delay Rate + 20% Normalized Customer Rating. This reflects real-world SLA priorities where timeliness is primary.*
- **Q2: What is the delay rate across delivery modes?**  
  *A: Express mode has a 27.50% delay rate, Same Day has 28.19%, Two Day has 25.79%, and Standard has 25.22%, closely tracking the network average of 26.68%.*
- **Q3: Why use Random Forest for delay prediction?**  
  *A: Random Forest captures non-linear interactions between weather, transit distance, and delivery mode while outputting interpretable Gini feature importance scores.*

---

## Author

**R. Harshith Subramanyam**

Aspiring Data Analyst
Interested in transforming raw data into meaningful business insights using Python, SQL, Machine Learning and Power BI.

**GitHub:** [Ramharshith17](https://github.com/Ramharshith17)

**Areas of Interest:** Data Analytics | Business Analytics | Data Engineering | Business Intelligence | Customer Analytics | Predictive Analytics**

*Building data-driven solutions to solve real-world business problems.*

---

## 📄 License & Attribution
Distributed under the MIT License.




