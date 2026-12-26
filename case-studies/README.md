# Case studies (anonymised)

## 1. Enterprise primary-sales platform & reconciliation
**Problem:** MIS reporting across six source packages disagreed with source
reports; refresh took ~2 hours.
**Built:** 135+ table-level ETL pipelines (Bronze/Silver/Gold), watermark
incremental loading, star-schema models, 20+ DAX measures, exception reporting.
**Proven:** ETL engineering, SQL optimisation, reconciliation (99.2%),
refresh reduced to ~10 minutes.

## 2. Secondary sales & competitive intelligence
**Problem:** no single view of distributor/product performance, market share
and coverage.
**Built:** medallion pipeline, market-share/growth/coverage dashboards,
drill-down and dynamic tooltips.
**Proven:** dimensional modelling, KPI design, data-quality flags, gap analysis.

## 3. HR analytics & billing efficiency
**Problem:** headcount/employee-cost and billing turnaround tracked manually.
**Built:** HR hierarchy reporting with RLS; billing TAT, pending and ageing views.
**Proven:** requirements translation, stakeholder reporting, operational analytics.

*All figures above are from my résumé; the datasets in this repo are synthetic.*
