-- Representative SQL patterns (generic schema, synthetic showcase)
-- 1) Reconciliation: source vs warehouse population bridge
SELECT
  SUM(CASE WHEN s.invoice_id IS NOT NULL AND w.invoice_id IS NULL THEN 1 ELSE 0 END) AS source_only,
  SUM(CASE WHEN s.invoice_id IS NULL AND w.invoice_id IS NOT NULL THEN 1 ELSE 0 END) AS warehouse_only,
  SUM(CASE WHEN s.invoice_id IS NOT NULL AND w.invoice_id IS NOT NULL THEN 1 ELSE 0 END) AS common_invoices
FROM source_invoices s
FULL OUTER JOIN warehouse_fact_sales w ON w.invoice_id = s.invoice_id;

-- 2) Data-quality profiling: duplicates and nulls
SELECT distributor_id, COUNT(*) AS dup_count
FROM fact_sales GROUP BY distributor_id, invoice_id HAVING COUNT(*) > 1;

SELECT COUNT(*) AS total_rows,
       SUM(CASE WHEN amount IS NULL THEN 1 ELSE 0 END) AS null_amounts,
       SUM(CASE WHEN distributor_id IS NULL THEN 1 ELSE 0 END) AS null_distributors
FROM fact_sales;

-- 3) Window functions: MoM growth and ranking
WITH monthly AS (
  SELECT DATE_TRUNC('month', sale_date) AS month, SUM(amount) AS sales
  FROM fact_sales GROUP BY 1)
SELECT month, sales,
       LAG(sales) OVER (ORDER BY month) AS prev_month_sales,
       ROUND(100.0*(sales-LAG(sales) OVER (ORDER BY month))
             / NULLIF(LAG(sales) OVER (ORDER BY month),0),1) AS mom_growth_pct,
       RANK() OVER (ORDER BY sales DESC) AS sales_rank
FROM monthly ORDER BY month;
