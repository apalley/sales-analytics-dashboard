\# Sales Analytics Dashboard - SQL \& Tableau Project



!\[Dashboard Preview](screenshots/dashboard\_overview.png)



\## Overview

Interactive sales and profitability analysis dashboard built with SQL and Tableau, analyzing 10,000+ orders across 4 years to identify business insights and optimization opportunities.



\## 🔗 Live Dashboard

\*\*\[View Interactive Dashboard on Tableau Public](https://public.tableau.com/views/SuperstoreSalesAnalyticsDashboard\_17688638014580/Dashboard1?:language=en-US\&:sid=\&:redirect=auth\&:display\_count=n\&:origin=viz\_share\_link)\*\*



\## Key Findings



\### Critical Business Insights Discovered:

1\. \*\*Discount Strategy Failure\*\*: Orders with 20%+ discounts show -37% profit margin, losing $135K annually

2\. \*\*Product Line Issues\*\*: Tables category losing $17K with -8.56% margin - immediate discontinuation recommended

3\. \*\*Regional Performance Gap\*\*: Central region underperforming (7.92% margin) due to poor product mix - sells unprofitable Furniture

4\. \*\*Customer Retention Excellence\*\*: 99.4% repeat customer rate with 709 customers making 6+ orders

5\. \*\*Growth Trajectory\*\*: 51% sales growth from 2014-2017, 88% profit growth



\## Technologies Used

\- \*\*SQL (SQLite)\*\* - Data extraction, transformation, and business analysis

\- \*\*Python\*\* - Data loading and preprocessing

\- \*\*Tableau Public\*\* - Interactive dashboard and visualizations

\- \*\*DB Browser for SQLite\*\* - Database management



\## Project Structure

```

sales-analytics-sql/

├── data/

│   └── superstore\_sales.csv          # Source data

├── sql/

│   └── business\_queries.sql          # 14 analytical queries

├── screenshots/

│   └── dashboard\_overview.png        # Dashboard images

├── superstore.db                      # SQLite database

├── README.md

└── requirements.txt

```



\## SQL Analysis Performed



\### 14 Business Intelligence Queries:

1\. Monthly sales trends and seasonality analysis

2\. Top 10 products by revenue

3\. Profit margin analysis by category

4\. Customer segment profitability comparison

5\. Top customer identification by lifetime value

6\. Regional performance metrics

7\. \*\*Discount impact analysis\*\* (critical finding)

8\. \*\*Sub-category deep dive\*\* (identified Tables problem)

9\. Shipping mode profitability

10\. Year-over-year growth analysis

11\. Repeat customer behavior analysis

12\. Category performance by region

13\. Time-series profit trends

14\. Customer lifetime value calculation



\## Dashboard Features



\### Interactive Visualizations:

\- \*\*Sales Trend Line Chart\*\* - Monthly revenue patterns with seasonality

\- \*\*Regional Performance Map\*\* - Geographic profit distribution

\- \*\*Category Analysis\*\* - Profit margins by product category

\- \*\*Top Products\*\* - Highest revenue-generating items

\- \*\*Discount Impact\*\* - Profitability by discount level

\- \*\*KPI Cards\*\* - Total sales, profit, orders, customers



\### Interactive Filters:

\- Category filter (Furniture, Office Supplies, Technology)

\- Regional filter (West, East, Central, South)

\- Date range selector



\## Business Recommendations



\*\*Immediate Actions:\*\*

\- Discontinue Tables sub-category (losing $17K annually)

\- Cap discounts at maximum 15% (20%+ discounts destroy margins)

\- Reallocate Central region product mix away from Furniture

\- Focus sales efforts on Office Supplies in West region (23.82% margins)



\*\*Strategic Focus:\*\*

\- Maintain exceptional customer retention (99.4% repeat rate)

\- Prioritize high-margin product categories (Paper products: 43% margin)

\- Leverage premium customer segment (First Class shipping customers)



\## Skills Demonstrated

\- SQL query development and optimization

\- Business intelligence and data analysis

\- Data visualization and dashboard design

\- Statistical analysis and trend identification

\- Stakeholder communication through visualizations



\## Author

\*\*Ananya Palley\*\*

\- LinkedIn: \[linkedin.com/in/ananya-palley](https://www.linkedin.com/in/ananya-palley/)

\- Email: apalley02@gmail.com



\## Acknowledgments

Dataset: Superstore Sales Dataset (publicly available retail data)

