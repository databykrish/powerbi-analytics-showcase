# Rebuild the showcase PBIX (10–15 minutes)

1. Open Power BI Desktop → Get Data → Text/CSV → load the files in `data/`.
2. Model view: relate monthly tables to a date/month dimension; keep brand,
   category, channel and division as dimension tables (star schema).
3. Add the measures from `dax/measures.md`.
4. Pages: Overview (KPI cards + trend), Competitive Intelligence
   (share/growth/coverage), Billing Efficiency (TAT/pending/ageing).
5. Save as `powerbi-analytics-showcase.pbix`, export page screenshots to
   `screenshots/`, and commit both to this repo.
6. Never commit production PBIX files or client data — synthetic only.
