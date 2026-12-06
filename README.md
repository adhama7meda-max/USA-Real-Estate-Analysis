# 🏠 USA Real Estate Market Analysis (1.58M+ Properties)

![USA Real Estate Analytics Dashboard](PowerBi/dashboard_preview.png)

## 📌 Project Overview

This end-to-end data analytics project explores **1.58 million+ real estate listings** across the United States. The workflow covers raw data cleaning and transformation in **SQL Server**, exploratory data analysis (EDA) in **Python**, and an interactive dark-themed executive dashboard built in **Power BI**.

---

## 🛠️ Tech Stack & Tools

* **SQL Server:** Data cleaning, handling missing/invalid records, deduplication, and feature engineering (`price_per_sqft`).

* **Python (`pandas`, `matplotlib`, `seaborn`):** Exploratory Data Analysis (EDA), distribution checks, and outlier inspection.

* **Power BI:** Data modeling, custom DAX measures, interactive slicers, cross-filtering, and bookmark-driven reset controls.

---

## 📊 Key Metrics & Executive Insights

* **Total Properties Analyzed:** `1.58M` (`690.58K` For Sale — `43.82%` | `885.35K` Sold — `56.18%`)

* **Average Property Price:** `$582.36K`

* **Average Property Size:** `2.04K SqFt`

* **Average Price per SqFt:** `$280.05`

* **Highest Avg Price Markets:** Hawaii (`$1.44M`), Virgin Islands (`$1.31M`), and California (`$1.07M`) lead national valuations.

* **Highest Listing Volume:** California (`190K`), Florida (`179K`), and Texas (`155K`) account for the largest share of total properties.

* **Bedroom-to-Value Trend:** Property size and average price scale consistently with bedroom count up to 7–9 bedrooms before plateauing.

---

## 📂 Repository Structure

```
USA-Real-Estate-Analysis/
│
├── Data/                              # Raw & cleaned dataset references
├── SQL/                               # SQL Server cleaning & transformation scripts
├── Python/                            # Exploratory Data Analysis (real_estate_eda.py)
├── PowerBi/
│   ├── USA_Real_Estate_Dashboard.pbix # Interactive Power BI report file
│   └── dashboard_preview.png          # High-resolution dashboard preview
└── README.md
```

---

## 🚀 How to Use

1. Clone this repository:

   ```
   git clone https://github.com/adhama7meda-max/USA-Real-Estate-Analysis.git
   
   ```

2. Open `PowerBi/USA_Real_Estate_Dashboard.pbix` in **Power BI Desktop**.

3. Use the left-hand slicers (`State`, `City`, `Bedrooms`, `Bathrooms`, `Status`) or click any chart element to dynamically filter the report, and click **Reset Filters** to restore the default view.

---

## 👤 Author

**Adham Ahmed** — Data Analyst & AI Student  
* GitHub: [@adhama7meda-max](https://github.com/adhama7meda-max)
