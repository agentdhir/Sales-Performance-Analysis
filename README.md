# 📊 Sales Performance & Profit Analysis (Superstore)

An end-to-end analysis of where a retailer loses profit, using **Excel, SQL (MySQL) and Power BI**.

---

## 🔍 Problem Statement
The business sold **$2.30M** over four years (2014-2017) but kept only **$286K** as profit, a **12.5% margin**.
Profit grew every year, yet 1,871 of 9,994 order lines lost money.

This project asks:
- Which regions, categories and sub-categories lose profit?
- How much of the loss comes from discounting, and from which discount level?
- What should change to protect margin?

---

## 📁 Dataset
- **Superstore retail data:** 9,994 order lines, 5,009 orders, 793 customers (US, Jan 2014 - Dec 2017)
- **Key fields:** Sales, Profit, Discount, Category, Sub-Category, Region, Segment

---

## 🛠️ Tools & Technologies
- **Excel** → data cleaning and exploratory analysis with pivot tables
- **SQL (MySQL)** → aggregation, `CASE` discount bands, share-of-loss analysis (`queries.sql`)
- **Power BI** → two-page interactive dashboard (`Dashboard.pbix`)

---

## 🔄 Analysis Workflow

### 1️⃣ Excel (EDA)
- Cleaned and structured the dataset
- Pivot tables for region, category and sub-category, and discount level
- Derived metric: **Profit Margin = Profit / Sales**

### 2️⃣ SQL Analysis
- Profit and margin by region and category
- Loss-making sub-categories and their average discount
- Discount bands with `CASE`: 0-10%, 10-20%, 20-30%, 30-40%, 40%+
- Share of sales and share of all losses coming from lines discounted 30% or more
- Profit by year, to check the trend
- Deep dive into **Tables**, the largest loss-making sub-category

### 3️⃣ Power BI Dashboard
**Page 1: Business Overview**: KPIs (Total Sales, Total Profit, Profit Margin); profit by region, category and sub-category

**Page 2: Discount Analysis**: profit by discount range, and by discount range and category

---

## 📊 Key Numbers

| Metric | Value |
|---|---|
| Sales / profit / margin | $2.30M / $286K / 12.5% |
| Profit by year | $49.5K (2014) → $61.6K (2015) → $81.8K (2016) → $93.4K (2017) |
| Lines discounted 30% or more | 13.9% of lines, 15.8% of sales, **-$135K profit, 89% of all losses** |
| Margin by discount band | 0-10%: 29.5% · 10-20%: 12.8% · 20-30%: 11.8% · 30-40%: **-10.8%** · 40%+: **-50.0%** |
| Weakest region | **Central**: 7.9% margin at a 24.0% average discount (overall: 12.5% margin, 15.6% discount) |
| Strongest region | West: $108K profit, 14.9% margin, 10.9% average discount |
| Loss-making sub-categories | **Tables -$17.7K** (26.1% average discount), Bookcases -$3.5K, Supplies -$1.2K |

---

## ⚠️ Root Cause
**Heavy discounting.** Margin stays positive up to a 30% discount and turns negative above it. Lines discounted 30% or
more are only 16% of sales but account for 89% of all losses. Central discounts the most and earns the lowest margin.
Tables, discounted 26% on average, is the biggest loss-maker.

Furniture as a whole is not loss-making (+$18.5K, 2.5% margin): its losses sit in Tables and Bookcases.

---

## 📊 Dashboard Preview

### 📌 Business Overview
![Overview](Dashboard_Overview.png)

### 📌 Discount Analysis
![Discount](Dashboard_Discount.png)

---

## 💡 Business Recommendations
- **Cap discounts at 30%**, or require approval above it: that is where margin turns negative
- Review pricing and discounting for **Tables and Bookcases**
- Start with **Central**: the highest average discount and the lowest margin
- Track the share of sales sold at 30%+ discount every month

---

## 🔎 Limitations
- This is correlation, not causation: heavily discounted lines may be clearance stock. Test a discount cap in one
  region (e.g. Central) before rolling it out.
- The data has sales and profit only, with no cost breakdown, so the analysis can't separate price from cost effects.

---

## 🔮 Future Improvements
- Customer segmentation (RFM analysis)
- Time-series trend and seasonality analysis
- DAX measures and drill-through in Power BI

---

## 🙋‍♂️ About Me
Aspiring **Data Analyst / Risk Analyst** who likes turning business questions into data answers.

**Skills:** SQL | Excel | Power BI | Python | Data Analysis | Business Insights
