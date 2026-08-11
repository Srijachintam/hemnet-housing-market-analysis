# 🏠 Swedish Housing Market Analysis

## 📌 Project Overview

This project analyses Swedish residential property sales data to understand housing-market performance, property pricing, bidding competition, regional differences, and potential buyer opportunities.

The project combines **SQL Server** for data validation and business analysis with **Microsoft Excel** for data cleaning, exploratory analysis, Pivot Tables, and dashboard visualisation.

The objective was to transform housing transaction data into meaningful business insights that could support buyers, sellers, real-estate professionals, and market analysts.

---

## 🎯 Business Questions

The analysis focuses on answering the following questions:

1. What are the key overall housing-market KPIs?
2. Which municipalities have the highest property prices?
3. Which municipalities experience the strongest bidding competition?
4. Which properties experienced the strongest bidding wars?
5. Where can buyers identify properties sold below asking price?
6. How did property prices change over time?
7. Which districts are the most expensive within each municipality?
8. How does property size influence sale price and price per square metre?
9. How does room count influence property pricing?
10. Are there data-quality issues that could affect the analysis?

---

## 🛠️ Tools Used

* **SQL Server**
* **SQL**
* **Microsoft Excel**
* **Pivot Tables**
* **Excel Dashboard**
* **Data Cleaning**
* **Data Visualisation**

---

## 📊 Dataset

The analysis covers approximately **500 residential property-sale records** from the Swedish housing market.

The dataset contains information such as:

* Asking price
* Final sale price
* Price per square metre
* Property area
* Number of rooms
* Municipality
* District
* Sale date
* Bidding-price difference
* Sale outcome

The analysed sales cover the period from **24 February 2022 to 17 June 2022**.

---

# 🔍 Data Quality Assessment

Before performing the business analysis, SQL was used to check the dataset for missing and invalid values.

The quality assessment identified:

| Data Quality Check      | Records |
| ----------------------- | ------: |
| Total records           |     500 |
| Missing asking price    |       1 |
| Missing final price     |       1 |
| Invalid or missing area |       2 |
| Missing sale date       |       3 |

Data-quality validation was performed before interpreting market results.

SQL:

`sql/01_data_quality_assessment.sql`

---

# 📈 Executive Market KPIs

The overall housing-market analysis produced the following headline indicators:

| KPI                          |       Result |
| ---------------------------- | -----------: |
| Total property records       |          500 |
| Average sale price           |   SEK 10.05M |
| Average price per m²         |   SEK 79,238 |
| Average bid difference       |       +7.82% |
| Properties sold above asking |       71.14% |
| Analysis period              | Feb–Jun 2022 |

### Business Interpretation

The market displayed strong seller-side competition during the analysed period.

An average property sold approximately **7.8% above asking price**, while more than **seven out of ten valid transactions closed above the original asking price**.

SQL:

`sql/03_executive_market_kpis.sql`

---

# 💰 Municipality Price Analysis

Median prices were calculated instead of relying only on averages because median values are less sensitive to unusually expensive properties.

Among municipalities meeting the query threshold:

| Municipality       | Total Sales | Median Sale Price | Median Price/m² |
| ------------------ | ----------: | ----------------: | --------------: |
| Danderyds kommun   |           5 |        SEK 19.50M |      SEK 92,905 |
| Nacka kommun       |          11 |        SEK 11.55M |      SEK 68,750 |
| Sundbybergs kommun |           9 |         SEK 9.80M |      SEK 66,727 |
| Stockholms kommun  |         325 |         SEK 9.30M |      SEK 86,154 |
| Sollentuna kommun  |          25 |         SEK 9.00M |      SEK 63,830 |
| Huddinge kommun    |          62 |         SEK 8.40M |      SEK 61,171 |
| Tyresö kommun      |          32 |         SEK 8.18M |      SEK 55,255 |
| Järfälla kommun    |          23 |         SEK 7.90M |      SEK 57,143 |

### Key Insight

**Danderyds kommun recorded the highest median sale price at approximately SEK 19.5M**, considerably higher than the other municipalities included in this comparison.

Stockholm, however, represented by far the largest number of transactions in the analysed sample.

SQL:

`sql/06_median_sale_price_by_municipality.sql`

---

# 🔥 Bidding Competition by Municipality

The project also examined how aggressively buyers competed above asking prices.

| Municipality | Valid Sales | Avg. Bid Difference | Sold Above Asking |
| ------------ | ----------: | ------------------: | ----------------: |
| Huddinge     |          62 |             +11.53% |            87.10% |
| Nacka        |          11 |              +9.20% |            90.91% |
| Stockholm    |         326 |              +7.87% |            69.33% |
| Järfälla     |          23 |              +6.63% |            60.87% |
| Tyresö       |          32 |              +5.15% |            68.75% |
| Sollentuna   |          25 |              +2.24% |            60.00% |

### Key Insights

**Huddinge showed the strongest average bidding premium**, with final prices averaging approximately **11.53% above asking price**.

**Nacka recorded the highest proportion of above-asking sales**, with approximately **90.91% of analysed properties selling above asking price**.

This demonstrates that the most expensive municipality is not necessarily the municipality experiencing the strongest bidding competition.

SQL:

`sql/07_bidding_competition_by_municipality.sql`

---

# 🏷️ Sale Outcome Analysis

Properties were classified into:

* Above Asking
* At Asking
* Below Asking
* Unknown / Missing Data

This analysis makes it easier to understand whether market conditions generally favoured buyers or sellers.

The executive analysis showed that approximately **71% of valid transactions sold above asking price**, indicating strong competition among buyers during the analysed period.

SQL:

`sql/04_sale_outcome_distribution.sql`

---

# 🛒 Buyer Opportunity Analysis

Properties selling below asking price were analysed separately to identify potential buyer opportunities.

The SQL query calculates both:

* Absolute price difference
* Percentage difference from asking price

For example, several properties in the dataset sold approximately **8–13% below their original asking prices**, showing that buyer opportunities still existed despite the generally competitive market.

SQL:

`sql/09_properties_sold_below_asking.sql`

---

# ⚔️ Strongest Bidding Wars

The opposite side of the market was analysed by identifying properties with the largest positive difference between asking and final sale prices.

This helps identify:

* Highly competitive properties
* Areas with strong buyer demand
* Transactions experiencing unusually large bidding premiums

SQL:

`sql/08_strongest_bidding_wars.sql`

---

# 📅 Monthly Market Trend

Property sales were aggregated by month to analyse:

* Number of transactions
* Average sale price
* Average price per square metre
* Average bidding premium

This provides a time-based view of changes in housing-market activity.

SQL:

`sql/10_monthly_market_trend.sql`

---

# 📉 Month-over-Month Price Analysis

A SQL window function was used to compare each month's average property price with the previous month.

The analysis uses:

```sql
LAG(average_sale_price)
OVER (ORDER BY sale_month)
```

This allows month-over-month percentage changes to be calculated without performing manual comparisons.

SQL:

`sql/11_month_over_month_price_change.sql`

---

# 🗺️ Most Expensive Districts

District-level analysis was performed within each municipality.

The SQL query uses:

```sql
DENSE_RANK()
```

to rank districts based on their average price per square metre.

The three most expensive districts within each municipality were then identified.

SQL:

`sql/12_most_expensive_districts.sql`

---

# 📐 Property Size Segmentation

Properties were divided into four size categories:

| Segment    | Property Area |
| ---------- | ------------- |
| Small      | Below 60 m²   |
| Medium     | 60–119 m²     |
| Large      | 120–179 m²    |
| Very Large | 180+ m²       |

For each segment, the analysis compares:

* Number of transactions
* Average sale price
* Average price per square metre
* Average bidding difference

This helps determine how property size influences pricing behaviour.

SQL:

`sql/13_property_size_segment_analysis.sql`

---

# 🚪 Room Count Analysis

Properties were also analysed according to their number of rooms.

For each room category, SQL calculates:

* Number of sales
* Average sale price
* Average price per square metre
* Average bidding premium

SQL:

`sql/14_room_count_analysis.sql`

---

# 🧠 SQL Techniques Demonstrated

This project demonstrates practical use of:

* `SELECT`
* `WHERE`
* `GROUP BY`
* `HAVING`
* `ORDER BY`
* `CASE`
* `COUNT()`
* `AVG()`
* `MIN()`
* `MAX()`
* `NULLIF()`
* Common Table Expressions (CTEs)
* Window functions
* `LAG()`
* `DENSE_RANK()`
* `PERCENTILE_CONT()`
* Conditional aggregation
* Percentage calculations
* Data-quality validation
* Market segmentation

---

# 📊 Excel Dashboard

The final Excel dashboard summarises the most important housing-market KPIs and allows the results to be explored visually.

![Swedish Housing Market Dashboard](images/hemnet_dashboard.png)

The dashboard complements the SQL analysis by converting query results into clear business-oriented visualisations.

---

# 🔄 Project Workflow

```text
Raw Housing Data
       ↓
Data Cleaning
       ↓
Data Quality Validation
       ↓
SQL Business Analysis
       ↓
Market Segmentation
       ↓
Trend Analysis
       ↓
Business Insights
       ↓
Excel Dashboard
```

---

# 💡 Key Business Insights

1. **Strong seller market:** Around **71.14%** of valid property transactions closed above asking price.

2. **Significant bidding competition:** The average transaction finished approximately **7.82% above asking price**.

3. **Huddinge showed the strongest bidding pressure:** Properties sold at an average premium of approximately **11.53%** over asking price.

4. **Nacka had the highest above-asking rate:** Approximately **90.91%** of analysed Nacka properties sold above asking.

5. **Danderyd was the highest-priced municipality in the median-price analysis:** Median sale price reached approximately **SEK 19.5 million**.

6. **Stockholm dominated transaction volume:** Stockholm accounted for substantially more analysed transactions than the other municipalities.

7. **Buyer opportunities still existed:** Despite strong overall competition, some properties sold materially below their asking prices.

---

# 📂 Repository Structure

```text
hemnet-housing-market-analysis/
│
├── README.md
│
├── data/
│   └── hemnet_cleaned_dataset.xlsx
│
├── sql/
│   ├── 01_data_quality_assessment.sql
│   ├── 02_validate_price_per_sqm.sql
│   ├── 03_executive_market_kpis.sql
│   ├── 04_sale_outcome_distribution.sql
│   ├── 05_municipality_market_performance.sql
│   ├── 06_median_sale_price_by_municipality.sql
│   ├── 07_bidding_competition_by_municipality.sql
│   ├── 08_strongest_bidding_wars.sql
│   ├── 09_properties_sold_below_asking.sql
│   ├── 10_monthly_market_trend.sql
│   ├── 11_month_over_month_price_change.sql
│   ├── 12_most_expensive_districts.sql
│   ├── 13_property_size_segment_analysis.sql
│   └── 14_room_count_analysis.sql
│
├── results/
│   ├── executive_market_kpis.csv
│   ├── bidding_competition_by_municipality.csv
│   ├── median_sale_price_by_municipality.csv
│   └── ...
│
├── dashboard/
│   └── hemnet_housing_dashboard.xlsx
│
└── images/
    └── hemnet_dashboard.png
```

---

# 🎯 Skills Demonstrated

This project demonstrates my ability to:

* Translate business questions into SQL queries
* Clean and validate real-world datasets
* Analyse market trends
* Perform regional and property segmentation
* Use SQL window functions for comparative analysis
* Identify business opportunities from data
* Create executive KPIs
* Build Excel dashboards
* Communicate technical analysis as clear business insights

---

## 👤 Author

**Srija Chintam**

Aspiring Data Analyst
Uppsala, Sweden

**Skills:** SQL | Excel | Python | Pandas | NumPy | Tableau | Data Visualisation | Business Analysis
