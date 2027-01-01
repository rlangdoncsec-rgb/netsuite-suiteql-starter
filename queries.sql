-- NetSuite SuiteQL Starter (free): 3 read-only queries every admin should run
-- Run in any SuiteQL tool (the SuiteQL Query Tool SuiteApp, a Suitelet using N/query, or the REST query endpoint).
-- Field availability depends on your account features and role permissions.
-- More: the NetSuite Saved Search Playbook has 15 saved searches with exact criteria,
-- columns and formulas: https://rlangdon.gumroad.com/l/netsuite-saved-search-playbook

-- 1. Access review: who can log in, and who should not
-- Released employees and inactive records that still have login access are the
-- most common audit finding. Review this list every quarter.
SELECT
  e.entityid,
  e.email,
  e.isinactive,
  e.releasedate,
  CASE WHEN e.releasedate IS NOT NULL THEN 'Released employee still has login'
       WHEN e.isinactive = 'T' THEN 'Inactive record with login flag'
       ELSE 'OK' END AS flag
FROM employee e
WHERE e.giveaccess = 'T'
ORDER BY flag, e.entityid;

-- 2. AR aging buckets by customer
-- Open invoice balance split into current, 1-30, 31-60, 61-90 and 90+ days past due.
SELECT
  BUILTIN.DF(t.entity) AS customer,
  SUM(t.foreignamountunpaid) AS open_balance,
  SUM(CASE WHEN t.duedate IS NULL OR t.duedate >= TRUNC(SYSDATE) THEN t.foreignamountunpaid ELSE 0 END) AS current_amt,
  SUM(CASE WHEN TRUNC(SYSDATE) - t.duedate BETWEEN 1 AND 30 THEN t.foreignamountunpaid ELSE 0 END) AS d1_30,
  SUM(CASE WHEN TRUNC(SYSDATE) - t.duedate BETWEEN 31 AND 60 THEN t.foreignamountunpaid ELSE 0 END) AS d31_60,
  SUM(CASE WHEN TRUNC(SYSDATE) - t.duedate BETWEEN 61 AND 90 THEN t.foreignamountunpaid ELSE 0 END) AS d61_90,
  SUM(CASE WHEN TRUNC(SYSDATE) - t.duedate > 90 THEN t.foreignamountunpaid ELSE 0 END) AS over_90
FROM transaction t
WHERE t.type = 'CustInvc'
  AND t.foreignamountunpaid > 0
GROUP BY BUILTIN.DF(t.entity)
ORDER BY over_90 DESC;

-- 3. Customers with no invoice in 12 months
-- Good for cleanup, win-back lists and keeping the customer list honest.
SELECT
  BUILTIN.DF(t.entity) AS customer,
  MAX(t.trandate) AS last_invoice,
  SUM(t.foreigntotal) AS lifetime_invoiced
FROM transaction t
WHERE t.type = 'CustInvc'
GROUP BY BUILTIN.DF(t.entity)
HAVING MAX(t.trandate) < ADD_MONTHS(TRUNC(SYSDATE), -12)
ORDER BY last_invoice;
