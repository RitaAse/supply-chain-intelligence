# Business Analysis

[← Back to Project Overview](../README.md)

## Table of Contents

- [Business Objective](#business-objective)
- [Analysis Scope](#analysis-scope)
- [Order and Delivery Performance](#1-order-and-delivery-performance)
- [Transportation and Logistics Performance](#2-transportation-and-logistics-performance)
- [Financial and Commercial Performance](#3-financial-and-commercial-performance)
- [Order Cancellation Exposure](#4-order-cancellation-exposure)
- [Business Improvement Priorities](#5-business-improvement-priorities)
- [Limitations](#6-limitations)
- [Conclusion](#conclusion)

## Business Objective

The objective of this project is to evaluate supply chain performance, identify operational and commercial challenges, and recommend areas for business improvement.

The analysis focuses on shipping reliability, service performance, geographical differences, profitability and order cancellations.

## Analysis Scope

| Metric | Value |
|---|---:|
| Analysis period | Jan 2015 – Jan 2018 |
| Order-item records | 180,519 |
| Total orders | 65,752 |
| Non-canceled orders | 62,897 |
| Geographical markets | 5 |

The executive overview includes all orders. Logistics and commercial analyses exclude canceled orders unless otherwise stated.

## 1. Order and Delivery Performance

| Delivery Status | Orders | Share |
|---|---:|---:|
| Late delivery | 36,048 | 54.82% |
| Advance shipping | 15,127 | 23.01% |
| Shipping on time | 11,722 | 17.83% |
| Shipping canceled | 2,855 | 4.34% |

### Finding

More than half of all orders are classified as late. Monthly performance trends suggest that shipping reliability is a recurring challenge rather than an isolated issue.

### Recommendation

Monitor shipping performance by service mode and prioritise improvements based on both the failure rate and the number of affected orders.

## 2. Transportation and Logistics Performance

| Shipping Mode | Orders | Scheduled Days | Actual Days | Schedule Exceedance |
|---|---:|---:|---:|---:|
| First Class | 9,602 | 1 | 2.00 | 100.00% |
| Second Class | 12,256 | 2 | 4.00 | 79.99% |
| Standard Class | 37,632 | 4 | 3.99 | 39.85% |
| Same Day | 3,407 | 0 | 0.48 | 48.37% |

### Findings and Recommendations

**First Class**

All non-canceled First Class orders exceed their scheduled shipping duration.

Validate the shipping records and assess whether the one-day shipping commitment is achievable.

**Second Class**

Second Class takes approximately four days, despite a two-day schedule. It provides almost no average speed advantage over Standard Class.

Review fulfilment processes, service costs and shipping commitments to restore its intended speed advantage or revise the service offering.

**Standard Class**

Standard Class handles approximately 60% of non-canceled orders and contributes approximately 42% of schedule exceedances.

Prioritise improvements in Standard Class because of the large number of affected orders.

**Same Day**

Approximately 48% of orders exceed their recorded zero-day schedule.

Review order cut-off times and validate how same-day shipping performance is recorded.

### Geographical Performance

Shipping schedule differences are more pronounced between shipping modes than between geographical markets.

First Class exceeds its schedule by one day across all five markets, while Second Class exceeds its schedule by approximately two days.

Review shared shipping policies and fulfilment processes before investing in market-specific improvements.

## 3. Financial and Commercial Performance

| Metric | Non-canceled Orders |
|---|---:|
| Recorded revenue | 31.64M |
| Recorded profit | 3.81M |
| Profit margin | 12.03% |
| Loss-making orders | 13,293 |
| Loss-making order share | 21.13% |

### Overall Profitability

Despite a positive overall profit margin, approximately one in five non-canceled orders is loss-making.

Investigate pricing, discounts, product mix and available cost information to identify opportunities to reduce unprofitable transactions.

### Market and Country Performance

Revenue and profitability vary across countries. High-revenue countries with below-average margins may offer greater profit improvement opportunities than smaller countries with very low margins.

Prioritise commercial reviews based on both revenue contribution and profit margin.

### Product Performance

High-revenue product categories generally maintain margins close to the overall benchmark, while smaller categories show greater variation.

Review high-revenue, low-margin categories and assess growth opportunities in higher-margin categories.

### Discount Strategy

Non-discounted items achieve the highest observed profit margin. However, higher discounts do not consistently correspond to lower margins.

Avoid reducing discounts across all products without further analysis. Evaluate promotional performance using sales volume, product margins and total profit contribution.

## 4. Order Cancellation Exposure

| Metric | All Orders | Non-canceled Orders |
|---|---:|---:|
| Total orders | 65,752 | 62,897 |
| Recorded revenue | 33.05M | 31.64M |
| Recorded profit | 3.97M | 3.81M |
| Profit margin | 12.00% | 12.03% |
| Loss-making order share | 21.15% | 21.13% |

Canceled orders account for:

- 2,855 orders (4.34% of total orders).
- 1.41M in recorded net sales.
- 4.26% of total recorded revenue.

Monitor cancellations by market, product category and shipping mode. Collect cancellation reasons to identify preventable cases.

The associated financial values represent recorded exposure, not confirmed financial losses.

## 5. Business Improvement Priorities

| Priority | Business Area | Recommended Action | Success Indicator |
|---|---|---|---|
| High | Service reliability | Validate First Class records and shipping commitments. | Schedule exceedance rate |
| High | Service differentiation | Restore or revise the Second Class service offering. | Actual shipping duration |
| High | Operational efficiency | Prioritise Standard Class improvements. | Number of schedule overruns |
| High | Profitability | Review high-revenue, low-margin business segments. | Profit contribution and margin |
| Medium | Discount strategy | Evaluate promotional profitability by segment. | Incremental promotional profit |
| Medium | Cancellations | Identify preventable cancellation patterns. | Cancellation rate |

Priorities are based on observed performance gaps, affected order volumes and recorded financial exposure. Implementation costs have not been assessed.

## 6. Limitations

- Recorded shipping durations do not confirm actual customer deliveries.
- Financial values do not confirm payment settlement or realised revenue.
- Observed patterns do not establish the causes of shipping delays or financial losses.
- Operational costs, carrier performance and cancellation reasons are unavailable.
- Financial reconciliation identified small differences between recorded and independently calculated values.

## Conclusion

The analysis identifies shipping reliability and commercial profitability as key business improvement areas.

Standard Class presents the largest volume-based shipping improvement opportunity, while First and Second Class require a review of their service commitments and actual performance.

Commercial improvements should focus on reducing loss-making transactions, reviewing underperforming business segments and identifying preventable cancellations.

Potential improvement opportunities are quantified in the [Business Value Assessment](business_value_assessment.md).


[↑ Back to Top](#business-analysis)