
🔗 Tableau Public Dashboard: [Dashboard Link](https://public.tableau.com/app/profile/akash.maurya3794/viz/CarPartsMarketplaceAnalysisDemandPricingMarketGapInsights/OverviewDash?publish=yes)

---

# 🚗 Car Parts Marketplace Analysis

---

## 📌 Project Overview

This project presents an **end-to-end data analytics solution** for a car parts marketplace, using **Excel, SQL Server, and Tableau** to transform raw data into actionable business insights.

The analysis focuses on identifying **demand patterns, pricing behavior, seller concentration, and market gaps** to support data-driven decision-making.

---

## 🔄 Project Workflow

- The project is structured into three stages:
- Data prepared in Excel → analyzed in SQL → visualized in Tableau using structured analytical layers.

1. **Data Preparation (Excel)**

   * Data profiling, cleaning, and standardization
   * Handling multilingual data and inconsistencies
   * Creating structured, analysis-ready datasets

2. **Data Analysis (SQL Server)**

   * Data modeling and transformation
   * Joins, aggregations, and advanced queries
   * Business-focused analysis (demand, pricing, seller activity, compatibility)

3. **Data Visualization (Tableau)**

   * Interactive dashboards
   * Insight-driven storytelling
   * Business-oriented visual analytics

---

## 📊 Key Insights

* **Market Concentration**

  * ~85% of listings and ~70% of sellers are concentrated in **Tbilisi**
  * Indicates strong geographic dependency

* **Category Dominance (Pareto Effect)**

  * Top **20% categories contribute ~77% of total revenue**
  * Demand is highly concentrated in a few product segments

* **Pricing Behavior**

  * ~47% of listings fall under **medium price range**
  * Median pricing reveals skew due to extreme values and data inconsistencies

* **Seller Dynamics**

  * A small group of sellers contributes a large share of listings
  * Indicates marketplace dependency on key sellers

* **Demand–Supply Gap (Core Insight 🔥)**

  * High-demand categories (e.g., cooling system, brake system) show **low supply coverage**
  * Clear opportunity for inventory optimization

* **Vehicle Compatibility**

  * Several parts show **65%+ compatibility across brands**
  * Highlights high-utility products with strong market potential

---

## 🔍 Advanced Analysis

- Pareto analysis (80/20 rule) for category contribution  
- Median vs average comparison for pricing distribution  
- Demand–supply gap identification  
- Compatibility coverage analysis  

--- 

## ⚠️ Data Limitations

- A significant portion of listings (~85%) lack vehicle compatibility data, limiting deeper compatibility analysis  
- Around 13K records contain zero pricing, which were excluded from pricing analysis  
- Date fields are inconsistent, restricting meaningful time-based analysis  

These limitations may impact the completeness of insights and should be addressed for more robust analysis.

--- 

## 📊 Dashboards Overview

### 🔹 1. Marketplace Overview

* Listings, revenue, seller distribution
* Geographic concentration
* Top categories and parts

![Preview](Tableau/dashboard/Overview_Dash.png)

---

### 🔹 2. Category & Pricing Analysis

* Category performance (Pareto analysis)
* Pricing distribution and trends
* Category vs availability gap across cities

![Preview](Tableau/dashboard/Category_Dash.png)

---

### 🔹 3. Market Gap & Compatibility Analysis

* Demand vs supply comparison
* Brand and model-level trends
* High compatibility parts
* Identification of market opportunities

![Preview](Tableau/dashboard/Demand_Dash.png)

---

## 🎯 Business Impact

This project identifies key opportunities to:

* Optimize inventory based on demand patterns
* Improve pricing strategies using distribution insights
* Reduce dependency on top sellers
* Enhance marketplace coverage across regions
* Address supply gaps in high-demand categories
* Improve product discovery using compatibility insights

---

## 🚀 Recommendations

Based on the analysis, the following actions are recommended:

- **Focus on High-Demand Categories**  
  Increase inventory for categories such as cooling systems and brake components where demand is high but supply is limited.

- **Leverage High-Compatibility Parts**  
  Promote and stock parts that are compatible across multiple vehicle brands to maximize reach and sales potential.

- **Optimize Pricing Strategy**  
  Use median-based pricing insights to set competitive and realistic prices, reducing the impact of outliers.

- **Reduce Seller Dependency**  
  Encourage new sellers and support smaller sellers to reduce reliance on a small group of high-volume sellers.

- **Expand Beyond Tbilisi**  
  Improve supply distribution in other cities to reduce geographic concentration and unlock new market opportunities.

- **Improve Data Quality**  
  Enforce mandatory fields for pricing and compatibility to enhance data reliability and improve decision-making.

  ---


## 📁 Project Structure

```text
car-parts-marketplace-analysis/
│
├── excel-analysis/        # Data cleaning & preparation
├── sql-analysis/          # SQL queries & analysis
├── tableau-dashboard/     # Final dashboards
├── data/                  # Dataset files
│
├── README.md              # Main project overview
├── excel-readme.md        # Detailed Excel stage
├── sql-readme.md          # Detailed SQL stage
```
---

## 🛠 Tools & Technologies

* **Microsoft Excel** (Data Profiling & Cleaning)
* **SQL Server** (Data Analysis & Transformation)
* **Tableau** (Data Visualization & Dashboarding)

---

## 🧠 Key Learnings

* Handling real-world messy and multilingual data
* Designing scalable data models for analysis
* Applying business-focused analytical thinking
* Building insight-driven dashboards
* Identifying market gaps using data

---

## 📌 Note

For a detailed breakdown of each stage:

* [📄 Excel Stage → ](Excel/excel_analysis_readme.md)
* [📄 SQL Analysis → ](SQL/sql_analysis_readme.md)

---

## 🚀 Conclusion

This project demonstrates how raw marketplace data can be transformed into **meaningful business insights**, enabling better decision-making in areas like **inventory planning, pricing strategy, and market expansion**.

---

