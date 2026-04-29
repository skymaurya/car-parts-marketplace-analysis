# 🧹 Data Preparation – Excel (Car Parts Marketplace)

---

## 📌 Overview

This stage focuses on **data profiling and cleaning** of a car parts marketplace dataset using Microsoft Excel and Power Query.

The objective was to transform raw, inconsistent data into a **structured and analysis-ready format** for further processing in SQL Server.

---

## 🔄 Project Context

This is the **first stage** of a three-stage data analysis project:

1. **Data Preparation (Excel)** ← *Current Stage*
2. **Data Analysis (SQL Server)**
3. **Data Visualization (Tableau)**

---

## 📂 Dataset Summary

The dataset consists of multiple relational tables, including:

* `applications` (~95K records) – main listings
* `product_category` – category hierarchy
* `seller` – seller details
* `application_status` – listing types
* `vehicles` & `vehicle_type` – vehicle data
* `compatibility` – part-to-vehicle mapping

---

## 🧹 Data Preparation Process

### 🔍 Data Profiling

* Validated row counts and structure
* Identified null values and duplicates
* Explored unique values and column distributions

---

### 🔤 Encoding Fixes

* Resolved corrupted text caused by encoding issues
* Re-imported data using **UTF-8 format**

---

### 🌍 Multilingual Standardization

* Dataset contained **Georgian, English, and Russian values**
* Created mapping logic to standardize categories into English

---

### 🏷 Category Cleaning

* Converted inconsistent category values into **uniform labels**
* Ensured compatibility for SQL and Tableau analysis

---

### 👤 Seller Data Handling

* Detected noisy seller names (symbols, numbers, phone numbers)
* Classified into categories (valid, random, symbols, etc.)
* Retained `seller_id` as the primary reliable identifier

---

### 🔒 Sensitive Data Handling

* Mobile numbers were masked (`***-***-***`)
* Excluded from analysis due to privacy and usability constraints

---

### 📍 Location Standardization

* Extracted city-level information from unstructured address data
* Created a clean `city_clean` column using Power Query
* Standardized location values (e.g., Tbilisi, Batumi, etc.)

---

### 🔗 Data Enrichment

* Merged `application_status` with listings
* Added readable `status_name` field

---

## ✅ Output of This Stage

* Cleaned and standardized dataset ready for SQL analysis
* Key derived fields:

  * `category_clean`
  * `seller_name_type`
  * `city_clean`
  * `status_name`

---

## ⚠️ Data Observations

* Presence of multilingual and inconsistent text data
* Noisy seller information
* Masked sensitive fields
* Unstructured address data requiring transformation

---

## 🎯 Outcome

This stage ensures that the dataset is:

* Consistent
* Structured
* Analysis-ready

and suitable for **advanced SQL-based analysis and visualization**.

---

##  Note

This document focuses only on the **data preparation stage**.

For further details:

- 👉 SQL Analysis → refer to 
* [📄 SQL Analysis → ](../SQL/sql_analysis_readme.md)
- 👉 Final insights & dashboards → refer to 
* [📄 Main README FILE → ](../README.MD)

---

## 🛠 Tools Used

* Microsoft Excel
* Power Query

---
