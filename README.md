# SaaS User Behaviour Funnel Analysis

## 📌 Project Overview

This project analyzes user behavior across a SaaS-style conversion funnel using event-level data. The objective was to identify user drop-off points, analyze acquisition channel performance, and derive actionable business insights to improve retention and conversion rates.

The original dataset followed an e-commerce event structure, which was behaviorally mapped into SaaS funnel stages for business-focused analysis.

---

# 🎯 Objective

The goal of this project was to:

* Build a user conversion funnel
* Identify major drop-off points
* Analyze conversion performance
* Compare acquisition channels
* Perform cohort-based trend analysis
* Create an interactive Power BI dashboard
* Generate actionable recommendations for business improvement

---

# 🛠 Tools & Technologies Used

| Tool     | Purpose                               |
| -------- | ------------------------------------- |
| SQL      | Data cleaning & analysis              |
| Excel    | Pivot tables & intermediate analysis  |
| Power BI | Interactive dashboard & visualization |
| GitHub   | Project version control               |

---

# 📂 Dataset Information

Dataset Source: Kaggle

The dataset contained user event-level activity with the following key fields:

* User ID
* Event
* Event Time
* Channel
* Revenue

---

# 🔄 Funnel Mapping Logic

The original dataset used e-commerce events:

| Original Event | SaaS Funnel Interpretation     |
| -------------- | ------------------------------ |
| Browse         | Landing / Awareness            |
| Add to Cart    | Engagement / First Feature Use |
| Checkout       | Upgrade Intent / Consideration |
| Purchase       | Paid Upgrade / Conversion      |

This mapping was performed to align user actions with SaaS behavioral funnel analysis.

---

# 📊 Analysis Performed

## 1. Data Cleaning

* Removed NULL values
* Removed duplicate records
* Standardized event fields
* Created mapped funnel stage column

---

## 2. Funnel Analysis

Calculated:

* User count at each funnel stage
* Conversion rates
* Drop-off percentages

### Funnel Stages

1. Landing
2. Engagement
3. Intent
4. Upgrade

---

## 3. Channel Analysis

Compared:

* Total users by acquisition channel
* Revenue contribution
* Revenue per user

### Channels

* Organic
* Paid
* Referral
* Email
* Google Ads

---

## 4. Cohort Analysis

Performed monthly trend analysis to evaluate:

* Active users over time
* Revenue trends
* Funnel performance across cohorts

---

# 📈 Dashboard Features (Power BI)

The Power BI dashboard includes:

* KPI Cards

  * Total Users
  * Total Revenue
  * Conversion Rate

* Funnel Visualization

* Drop-off Analysis

* Channel Performance Dashboard

* Cohort & Trend Analysis

* Interactive Filters & Slicers

---

# 🔍 Key Insights

* The largest drop-off occurred between Browse and Add to Cart stages.
* Paid acquisition channels generated the highest revenue.
* Checkout abandonment indicated possible friction in conversion flow.
* Recent cohorts showed stronger engagement trends.

---

# 💡 Recommendations

* Improve onboarding and engagement experience.
* Reduce checkout friction and simplify user flow.
* Optimize mobile experience for better conversion.
* Invest more in high-performing acquisition channels.
* Implement retargeting strategies for abandoned users.

---

# 📁 Project Structure

```text
📦 SaaS Funnel Analysis
 ┣ 📂 SQL
 ┃ ┗ analysis_queries.sql
 ┣ 📂 Excel
 ┃ ┗ funnel_analysis.xlsx
 ┣ 📂 PowerBI
 ┃ ┗ dashboard.pbix
 ┣ 📂 Reports
 ┃ ┗ Funnel_Insight_Report.pdf
 ┣ 📂 Screenshots
 ┃ ┗ dashboard_preview.png
 ┗ 📜 README.md
```

---

# 🚀 How to Run the Project

## SQL

Run the SQL queries in MySQL or compatible SQL environment.

## Excel

Open the Excel workbook to view pivot tables and intermediate analysis.

## Power BI

Open the `.pbix` file in Power BI Desktop to explore the interactive dashboard.

---

# 👩‍💻 Author

Irba Rizwan

---

# 📌 Project Type

Data Analytics Internship Project – Funnel Analysis for SaaS Product

