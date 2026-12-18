# Power BI Dashboard Build Specification

## Page 1 — Executive Overview
**Layout**
- Top row: Delivered Revenue, Delivered Profit, Delivered Orders, AOV, Profit Margin, Return Rate.
- Middle: Monthly Revenue & Profit line chart; Revenue by Category bar chart.
- Bottom: Revenue by Region, Revenue by Sales Channel, Order Status distribution.
- Slicers: Date, Region, Category, Sales Channel.

## Page 2 — Customer & Product Insights
- Top 10 products by delivered revenue.
- Customer segment table: customer count, revenue, average orders.
- Revenue contribution by customer segment.
- Product/category drill-through.
- Slicers: Category, Region, Sales Channel.

## Design guidance
- Use a restrained navy/blue/white palette.
- Keep currency formatted as ₹ with compact units (₹K/₹L) where appropriate.
- Use clear titles that state the business question.
- Add a small footer: "Synthetic portfolio dataset | Jan–Dec 2025".
- Avoid 3D charts and excessive decoration.

## Validation checklist
- Compare every KPI card with Executive_Summary in Excel.
- Confirm return/cancellation rates use all orders as denominator.
- Confirm delivered revenue/profit filters exclude non-delivered statuses.
- Test each slicer across all intended visuals.
- Add a visible note that data is synthetic.
