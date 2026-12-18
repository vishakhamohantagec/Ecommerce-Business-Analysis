# User Stories & Acceptance Criteria

## Epic: E-commerce performance visibility

### US01 — Executive scorecard
As an E-commerce Head, I want to see revenue, profit, AOV, delivered orders, return rate and cancellation rate so that I can assess business health quickly.
**Acceptance criteria:** Each KPI has a documented definition; delivered revenue/profit exclude returned and cancelled orders; KPI values reconcile with the SQL scorecard.

### US02 — Trend analysis
As a business manager, I want monthly revenue and profit trends so that I can identify seasonal peaks and periods needing investigation.
**Acceptance criteria:** Month is chronological; revenue and profit can be compared; date filters update all related visuals.

### US03 — Category and regional comparison
As a category or regional manager, I want to compare performance across categories and regions so that I can prioritize investigation.
**Acceptance criteria:** Revenue, profit and order count are available; sorting by revenue is supported; no category or region is silently omitted.

### US04 — Customer prioritization
As a CRM lead, I want a customer-value view so that I can design retention experiments.
**Acceptance criteria:** Segment logic is documented; segment totals reconcile to the analyzed customer population; the view is labeled as an analytical proxy, not a validated churn prediction.

### US05 — Order outcomes
As an Operations Lead, I want to monitor returns and cancellations so that I can investigate process friction.
**Acceptance criteria:** Order outcomes can be compared by category and channel; rates use all orders as denominator unless explicitly stated otherwise.
