# 🚗 Tata Motors Car Analytics Dashboard

![Power BI](https://img.shields.io/badge/PowerBI-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)
![Python](https://img.shields.io/badge/Python-3776AB?style=for-the-badge&logo=python&logoColor=white)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-316192?style=for-the-badge&logo=postgresql&logoColor=white)
![Pandas](https://img.shields.io/badge/Pandas-150458?style=for-the-badge&logo=pandas&logoColor=white)

---

## 📌 Project Overview

This is a **complete end-to-end Data Analytics project** built on real-world style Tata Motors data. Starting from a raw CSV file with **100,000 records and 71 columns**, I built a full data pipeline — cleaned the data using Python, stored it in PostgreSQL, wrote 22+ business SQL queries, and finally built an interactive 3-page Power BI dashboard.

This project covers everything a Data Analyst does on the job:
- Raw data ingestion and cleaning
- Database design and loading
- Business-driven SQL analytics
- Interactive visual storytelling

---

## 🛠️ Tech Stack

| Tool                    | Purpose                               |
|-------------------------|---------------------------------------|
| Python (Pandas)         | Data Cleaning & Processing            |
| SQLAlchemy + psycopg2   | Python to PostgreSQL Connection       |
| PostgreSQL              | Data Storage & Schema Design          | 
| pgAdmin                 | Database Management                   | 
| SQL                     | Business Analytics & Window Functions |
| Power BI                | Interactive Dashboard & DAX Measures  |
| Jupyter Notebook        | Development Environment               |

---

## 📂 Dataset
Due to file size limits, the cleaned dataset is available here:

👉👉 [Download tata_cleaned.csv](https://drive.google.com/file/d/1zpmdynurwXMAkDf4J7TJ5AYyMRWSYA5p/view?usp=drive_link)

Original dataset: [Kaggle — Tata Motors Data](https://www.kaggle.com/datasets/vengateshvengat/tata-motors-datas)

---

## 📁 Project Structure
```
tata-motors-analytics/

│

├── data/

│   └── tata_cleaned.csv           # Cleaned dataset (100K records, 69 columns)

│

├── notebooks/

│   └── 01_data_cleaning.ipynb     # Full Python cleaning pipeline

│

├── sql/

│   └── analysis_queries.sql       # Sql Queries for insights

│

├── powerbi/

│   └── Tata_Motors_Analytics.pbix # 3-page interactive dashboard

│

├── screenshots/

│   ├── sales_analysis.png

│   ├── product_analysis.png

│   ├── market_analysis.png

│   ├── pgadmin.png

│   └── jupyter_notebook.png

│

└── README.md
```
---

## 🔄 Complete Data Pipeline
```
📂 Raw CSV (100,000 rows × 71 columns)

↓

🐍 Python + Pandas

• Dropped columns with 40%+ null values (71 → 69 columns)

• Fixed sales_date to datetime format

• Extracted sale_year and sale_month columns

• Removed duplicate rows

• Dropped rows with null values in key columns

• Saved as tata_cleaned.csv

↓

🐘 PostgreSQL (via SQLAlchemy)

• Created database: tata_cars_analytics

• Loaded cleaned data into table: tata_sales

• Verified load with SELECT queries

↓

🔍 SQL Analytics (22 Queries)

• Sales trends, regional analysis

• Window functions: RANK, DENSE_RANK, ROW_NUMBER

• LAG() for MoM growth

• Running totals with SUM OVER

↓

📊 Power BI Dashboard

• 3 pages with 7 DAX measures

• Interactive slicers

• KPI cards, bar charts, line charts, scatter plots, donut charts
```
---

## 📊 Dashboard Pages

### 🔹 Page 1 — Sales Analysis
Answers the question: **How are Tata Motors sales performing?**

| KPI              | Value        |
|------------------|--------------|
| Total Revenue    | ₹152 Billion |
| Total Units Sold | 199K         |
| Total Dealers    | 1,000        |

**Visuals:**
- Top 5 Models by Units Sold (Bar Chart)
- Sales by Region — South, East, Central, West, North (Column Chart)
- Yearly Sales Trend 2000–2025 (Line Chart)
- Slicers: Year, Dealer City, Fuel Type

---

### 🔹 Page 2 — Product Analysis
Answers the question: **Which Tata cars are the best products?**

| KPI            | Value      |
|----------------|------------| 
| Avg Sale Price | ₹1.52M     |
| Avg Mileage    | 16.07 kmpl |
| EV Sales %     | 26.84%     |

**Visuals:**
- Safety Rating by Model (Bar Chart)
- Top Models by Mileage — Excluding EVs (Bar Chart)
- Price vs Mileage Analysis (Scatter Plot)
- Sales by Fuel Type (Donut Chart)
- Slicers: Fuel Type, Body Type

---

### 🔹 Page 3 — Market Analysis
Answers the question: **Where is the market heading?**

| KPI           | Value        |
|---------------|--------------|
| MoM Growth %  | 3.92%        |
| Total Revenue | ₹152 Billion |
| EV Sales %    | 26.84%       |

**Visuals:**
- EV vs Petrol Yearly Trend (Line Chart)
- Fuel Type Market Share (Donut Chart)
- Revenue by Body Type (Bar Chart)
- Top Models by Revenue (Bar Chart)
- Slicers: Dealer City, Fuel Type, Region, Year

---

## 🔍 Key Business Insights

| # | Insight |
|---|---------|
| 🏆 | **Punch** is the best selling Tata model |
| ⚡ | **EV sales tripled** since 2020 — fastest growing segment |
| 🚙 | **Hatchbacks** dominate revenue at ₹70 Billion+ |
| ⛽ | **Petrol** leads market share at 37.28% |
| 📈 | Sales grew from **317 units (2000)** to **29,622 units (2025)** |
| 💰 | **Nexon EV** generates highest revenue among all models |
| 🗺️ | Sales evenly distributed across all **5 regions** |
| 🔧 | **Punch** also leads in average mileage among petrol cars |

---

## 🧠 SQL Concepts Covered

| Concept | Queries Used In |
|---------|----------------|
| GROUP BY + Aggregations | Queries 1–13 |
| RANK() | Revenue ranking, dealer ranking |
| DENSE_RANK() | Top models per region, fuel per region |
| ROW_NUMBER() | Row numbering per region |
| LAG() | Month over Month growth |
| SUM() OVER() | Running totals |
| PARTITION BY | Regional and yearly analysis |
| Subqueries | All window function queries |

---

## 📐 DAX Measures

```dax
Total Revenue = SUM(tata_sales[sale_price_inr])

Total Units Sold = SUM(tata_sales[sales_units])

Avg Sale Price = AVERAGE(tata_sales[sale_price_inr])

Avg Mileage = AVERAGE(tata_sales[mileage_kmpl])

Total Dealers = DISTINCTCOUNT(tata_sales[dealer_name])

EV Sales % =
DIVIDE(
    CALCULATE([Total Units Sold], tata_sales[fuel_type] = "Electric"),
    [Total Units Sold]
) * 100

MoM Growth % =
VAR CurrentMonth = [Total Revenue]
VAR PrevMonth = CALCULATE([Total Revenue],
    DATEADD(tata_sales[sales_date], -1, MONTH))
RETURN DIVIDE(CurrentMonth - PrevMonth, PrevMonth)
```

---

## 📸 Dashboard Screenshots

### Sales Analysis
![Sales Analysis](screenshots/sales_analysis.png)

### Product Analysis
![Product Analysis](screenshots/product_analysis.png)

### Market Analysis
![Market Analysis](screenshots/market_analysis.png)

---

## 🚀 How to Run This Project

**Step 1 — Clone the repo**
```bash
git clone https://github.com/up-code137/tata-motors-analytics.git
```

**Step 2 — Install Python dependencies**
```bash
pip install pandas sqlalchemy psycopg2-binary
```

**Step 3 — Setup PostgreSQL**
- Create database: `tata_cars_analytics`
- Run the Jupyter notebook to load data

**Step 4 — Run SQL queries**
- Open pgAdmin
- Run `sql/analysis_queries.sql`

**Step 5 — Open Power BI**
- Open `powerbi/Tata_Motors_Analytics.pbix`
- Update PostgreSQL connection with your credentials

---

## 👨‍💻 About Me

**Sameer Sinha**
Final Year B.Tech IT Student — MSIT Delhi (Graduating 2027)
Aspiring Data Engineer / Data Analyst

**Skills:** Python • SQL • PostgreSQL • Power BI • PySpark • Databricks • AWS

[![LinkedIn](https://img.shields.io/badge/LinkedIn-0077B5?style=for-the-badge&logo=linkedin&logoColor=white)](https://linkedin.com/in/sameersinha-de)
[![GitHub](https://img.shields.io/badge/GitHub-100000?style=for-the-badge&logo=github&logoColor=white)](https://github.com/up-code137)

---

## ⭐ If this project helped you, give it a star!

> *"Data is the new oil — but only if you know how to refine it."*
