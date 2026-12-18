# QuickBite – Food Delivery Operations & Customer Behaviour Analysis

**Data Analyst Virtual Internship | Logic Byte | Batch 011**

## Project Overview

QuickBite is a data analytics project focused on understanding food delivery operations, delivery performance, cancellations, revenue trends, and customer retention.

The project uses Python, Excel, SQL, and data visualization techniques to transform raw operational data into meaningful business insights and actionable recommendations.

## Project Objectives

- Audit and clean four related datasets.
- Analyse delivery performance and late deliveries.
- Identify cancellation patterns across cities.
- Evaluate restaurant and vehicle-level performance.
- Analyse customer retention and repeat purchase behaviour.
- Compare customer behaviour across coupon cohorts.
- Generate business recommendations using data-driven findings.

## Dataset Overview

The project works with four datasets:

- Orders
- Customers
- Restaurants
- Riders

The analysis covers **14,673 orders** across the available observation period.

## Tools & Technologies

| Tool | Purpose |
|---|---|
| Python | Data cleaning and analysis |
| Pandas & NumPy | Data manipulation |
| Matplotlib & Seaborn | Data visualization |
| SQL | Business queries and validation |
| SQLite | Database management |
| Microsoft Excel | KPI analysis and PivotTables |
| Google Colab | Notebook development |
| GitHub | Project documentation and version control |

## Key Business Findings

- Total orders analysed: **14,673**
- Delivered orders: **13,436**
- Cancelled orders: **1,237**
- Cancellation rate: **8.43%**
- Average measurable delivery time: **33.44 minutes**
- Late delivery rate: **43.27%**
- Delivered-order net revenue: **8,328,312**

### Operational Insights

- Cycle deliveries recorded the highest late-delivery rate at 73.09%.
- Bengaluru recorded the highest city-level late-delivery rate at 55.17%.
- Evening peak hours showed increased delivery delays.
- Rider unavailability was the leading cancellation reason.

### Customer Behaviour Insights

- Customers with an on-time first measurable delivery showed a higher repeat rate than customers with a late first measurable delivery.
- The QUICK50 cohort recorded a 70.73% repeat rate.
- The non-QUICK50 cohort recorded a 77.72% repeat rate.
- Customer ratings declined as delivery delays increased.

*These findings represent observed associations and should not be interpreted as proof of causation.*

## Project Structure

```text
QuickBite-Data-Insights/
│
├── notebook/
│   └── QuickBite_Project02_Guruprasath_R.ipynb
│
├── data/
│   ├── quickbite_orders_clean.csv
│   ├── QuickBite_Analysis_Data.csv
│   └── [Source datasets, subject to sharing permission]
│
├── sql/
│   ├── p2_schema.sql
│   ├── QuickBite_SQL_Setup.sql
│   ├── QuickBite_Analysis.sql
│   ├── QuickBite_Analysis_Complete.sql
│   ├── QuickBite_SQL_Results_Complete.xlsx
│   └── QuickBite_SQL_Validation.xlsx
│
├── charts/
│   ├── 01_Delivery_Time_Distribution.png
│   ├── 02_Late_Delivery_Heatmap.png
│   ├── 03_Late_By_Vehicle.png
│   ├── 04_Rating_By_Delay.png
│   └── 05_Cancellation_By_City.png
│
├── report/
│   └── QuickBite_Process_Report_Guruprasath_R.pdf
│
├── QuickBite_Analysis_Batch011.xlsx
├── QuickBite_Cohort_Retention.csv
├── QuickBite_Late_Repeat_Analysis.csv
└── QuickBite_Coupon_Repeat_Analysis.csv
```

## Business Recommendations

1. Improve rider capacity during evening peak hours.
2. Investigate rider availability and vehicle allocation.
3. Introduce proactive delay notifications and customer service recovery strategies.

## Project Deliverables

- Completed Python analysis notebook
- Cleaned and analysis-ready datasets
- Excel KPI dashboard and PivotTables
- SQL scripts and query results
- Operational analysis charts
- Customer retention and repeat-purchase analysis
- Detailed project process report

## Conclusion

The QuickBite project demonstrates how data analytics can support operational decision-making and customer behaviour analysis in food delivery businesses.

By combining Python, SQL, Excel, and visualization techniques, the project identifies opportunities to improve delivery efficiency, reduce cancellations, and strengthen customer retention.

---

**Prepared by:** Guruprasath R  
**Programme:** Data Analyst Virtual Internship  
**Organization:** Logic Byte  
**Batch:** 011  
**Project:** QuickBite – Project 02

*This project was completed as part of the Logic Byte Data Analyst Virtual Internship.*
