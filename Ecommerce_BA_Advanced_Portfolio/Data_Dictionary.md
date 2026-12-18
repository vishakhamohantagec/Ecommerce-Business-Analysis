# Data Dictionary

| Column | Type | Meaning |
|---|---|---|
| Order_ID | Text | Unique synthetic order identifier |
| Order_Date | Date | Order date |
| Customer_ID | Text | Synthetic customer identifier |
| Region | Category | North, South, East, West or Central |
| Sales_Channel | Category | Website, Mobile App or Marketplace |
| Customer_Segment | Category | Illustrative New, Returning or VIP label |
| Category | Category | Product category |
| Product | Text | Product name |
| Quantity | Integer | Units in order |
| Unit_Price_INR | Decimal | Unit price in INR |
| Discount_Rate | Decimal | Discount fraction; 0.10 means 10% |
| Order_Status | Category | Delivered, Returned or Cancelled |
| Revenue_INR | Decimal | Order revenue; returns are negative, cancellations zero |
| Cost_INR | Decimal | Product cost; returned orders negative, cancellations zero |
| Profit_INR | Decimal | Revenue minus cost |

## Data quality notes
- 2,400 generated order records across calendar year 2025.
- Customer IDs are synthetic and do not identify real people.
- Dataset was generated for practice; do not describe the findings as actual company performance.
