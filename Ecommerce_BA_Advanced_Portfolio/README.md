# E-commerce Business Performance Analysis

**Portfolio case study | Excel + MySQL 8 + Power BI specification**

## Project summary
An end-to-end Business Analyst portfolio case study exploring e-commerce performance across product categories, regions, sales channels and customer groups. The work includes requirements documentation, KPI definitions, SQL analysis, Excel reporting and a Power BI dashboard build specification.

> **Data transparency:** `ecommerce_orders.csv` contains 2,400 synthetic records generated for this portfolio. It is not real company data. Findings are illustrative, not claims about a real business.

## Business questions
1. What are delivered revenue, profit, AOV and profit margin?
2. Which categories, regions and channels contribute most to delivered revenue?
3. How does revenue change month over month?
4. Which products and customer groups contribute most?
5. What are the return and cancellation rates, and where should they be investigated?

## Deliverables
| File | Purpose |
|---|---|
| `ecommerce_orders.csv` | Synthetic source data |
| `Ecommerce_Executive_Analysis.xlsx` | Excel scorecard, analysis tables and charts |
| `analysis_queries_mysql8.sql` | 10 MySQL 8 analysis queries |
| `BRD_Business_Requirements.md` | Business context, scope, KPIs and requirements |
| `User_Stories_Acceptance_Criteria.md` | User stories and acceptance criteria |
| `PowerBI_DAX_Measures.dax` | Reusable Power BI measures |
| `PowerBI_Dashboard_Specification.md` | Dashboard page design and validation |
| `Executive_Findings_Recommendations.md` | Findings and business recommendations |
| `Data_Dictionary.md` | Field definitions and data quality notes |
| `Resume_Project_Description.txt` | Honest resume wording |

## How to complete the project
1. Open the Excel workbook and review the Executive Summary and analysis tabs.
2. Import `ecommerce_orders.csv` into MySQL 8 as `ecommerce_orders`.
3. Run the SQL file and compare the results with the Excel workbook.
4. Build the Power BI report using the DAX measures and dashboard specification.
5. Capture dashboard screenshots and add them to this repository after validating all filters and KPIs.
6. Read the BRD and user stories so you can explain the business problem, requirements and acceptance criteria in an interview.

## Suggested repository topics
`business-analysis` `excel` `sql` `power-bi` `ecommerce` `portfolio-project`

## Interview talking points
- Why headline revenue and profit use delivered orders only.
- Why return/cancellation rates use all orders as denominator.
- Difference between a business requirement and a user story.
- How KPI definitions support consistent reporting.
- Why revenue alone is insufficient for channel investment decisions.
- Why synthetic data requires careful, transparent wording.

## Limitations
- Data is synthetic and should not be represented as company experience.
- Customer segmentation is an analytical proxy, not a trained churn model.
- SQL is written for MySQL 8+.
- The Power BI dashboard is not included as a `.pbix`; it must be built and validated in Power BI Desktop before claiming it as complete.
