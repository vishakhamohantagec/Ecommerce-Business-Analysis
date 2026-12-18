# Business Requirements Document (BRD)
## Project: E-commerce Revenue & Customer Performance Improvement

**Document type:** Portfolio case study | **Version:** 1.0 | **Data period:** Jan–Dec 2025  
**Data note:** All records are synthetic and generated for demonstration.

## 1. Business context
A fictional online retailer wants a consistent view of revenue, profitability, product performance, customer value and order outcomes. Leaders currently lack a consolidated scorecard to compare categories, regions and sales channels.

## 2. Problem statement
Management cannot easily identify where revenue is generated, where margin may be at risk, and which customer/order patterns deserve operational attention.

## 3. Objectives
- Establish a trusted KPI baseline for delivered orders.
- Compare sales by month, category, region and channel.
- Identify high-value and potentially at-risk customer groups.
- Monitor returns and cancellations as operational indicators.
- Convert analysis into prioritized, measurable recommendations.

## 4. Stakeholders
| Stakeholder | Need |
|---|---|
| Head of E-commerce | Overall performance and growth opportunities |
| Category Manager | Category/product contribution and margin |
| Regional Operations Lead | Regional performance and fulfilment issues |
| CRM/Marketing Lead | Customer segments and retention opportunities |
| Finance Analyst | Revenue, cost and profit definitions |

## 5. Scope
**In scope:** order-level analysis, delivered revenue/profit, AOV, monthly trends, category/region/channel comparison, product ranking, customer segmentation proxy, return/cancellation monitoring.

**Out of scope:** live company data, causal attribution, forecasting, inventory optimization, customer-level personal data, production deployment.

## 6. KPI definitions
| KPI | Definition |
|---|---|
| Delivered Revenue | Sum of Revenue_INR where Order_Status = Delivered |
| Delivered Profit | Sum of Profit_INR where Order_Status = Delivered |
| AOV | Delivered Revenue / Delivered Orders |
| Profit Margin | Delivered Profit / Delivered Revenue |
| Return Rate | Returned order count / all orders |
| Cancellation Rate | Cancelled order count / all orders |

## 7. Functional requirements
- FR01: Users can filter reporting by date, region, channel and category.
- FR02: Dashboard displays the six headline KPIs.
- FR03: Dashboard shows monthly revenue and profit trends.
- FR04: Users can compare category, region and channel performance.
- FR05: Users can inspect top products and customer segments.
- FR06: Dashboard provides order-status breakdown.

## 8. Non-functional requirements
- NFR01: KPI definitions must be documented and consistent.
- NFR02: Source data must be synthetic or publicly licensed.
- NFR03: Dashboard should be readable on a standard laptop display.
- NFR04: Refresh process and data limitations must be documented.

## 9. Acceptance criteria
- All source rows are represented after import.
- Distinct Order_ID count equals source row count.
- KPI cards reconcile to SQL output.
- Date/category/region/channel filters affect visuals consistently.
- Returned and cancelled orders are not counted as delivered revenue.
- Limitations and synthetic-data status are visible in project documentation.

## 10. Assumptions and risks
- The dataset is simulated and does not establish real-world causality.
- The customer segment field is illustrative; the RFM analysis is a proxy.
- Negative revenue/cost on returned orders is represented in source data, but headline revenue metrics filter to delivered orders.
- SQL syntax is written for MySQL 8+ and may require small changes for other database engines.
