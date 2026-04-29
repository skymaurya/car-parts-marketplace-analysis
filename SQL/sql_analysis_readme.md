# 🧠 SQL Analysis – Car Parts Marketplace

---

## 📌 Overview

This stage focuses on analyzing the cleaned dataset in SQL Server to uncover patterns in category demand, pricing behavior, seller activity, and vehicle compatibility.

The goal was to transform structured data into meaningful insights that explain marketplace dynamics and highlight key data gaps.

---

## 🛠 What Was Done

* Imported cleaned data into SQL Server using a **staging → analysis schema**
* Built analysis-ready tables:

  * `applications_enriched`
  * `vehicle_compatibility`
* Performed analysis using:

  * Aggregations and groupings
  * Joins across multiple tables
  * Window functions (ranking, cumulative contribution)
  * CTEs for modular query design

---

## 📊 Key Analysis Performed

* **Category Demand Analysis**
  Identified top-performing and low-demand categories

* **Pareto Analysis**
  Measured cumulative contribution of categories to total sales

* **Price Analysis**
  Evaluated price distribution and created custom price segments

* **Seller Analysis**
  Analyzed seller contribution and identified concentration patterns

* **Vehicle Compatibility Analysis**
  Studied brand coverage and compatibility depth of parts

* **Market Gap Analysis**
  Compared listing volume with compatibility coverage

* **Listing & Geographic Analysis**
  Analyzed distribution across cities, condition, and listing types

* **Multi-Dimensional Analysis**
  Category × city and city-wise top product analysis

---

## 🔍 Key Findings

* Top 20% categories contribute ~77% of total sales
* A small group of sellers (~5%) generate ~66% of listings
* Marketplace follows a **high concentration + long-tail structure**
* Medium-priced items dominate volume, while high-priced items drive revenue
* ~90% of listings and sellers are concentrated in a single city (Tbilisi)
* Only ~15–16% of listings include vehicle compatibility data
* Several categories show high listings but low compatibility coverage

---

## ⚠️ Data Observations

* Presence of zero/invalid pricing records
* Missing vehicle compatibility for majority of listings
* Inconsistent seller information
* Incomplete time-based data

---

## 📎 Note

This document provides a focused view of the SQL analysis stage.
For detailed data cleaning steps, refer to the 
* [📄 Excel Stage → ](../Excel/excel_analysis_readme.md).

The final project summary and visualization insights are covered in the 
* [📄 Main README FILE → ](../README.MD).

---
