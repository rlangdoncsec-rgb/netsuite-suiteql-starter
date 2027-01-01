# NetSuite SuiteQL Starter

Three free, read-only SuiteQL queries every NetSuite admin should run.

| # | Query | Why |
|---|-------|-----|
| 1 | Access review | Released employees and inactive records that can still log in. The most common audit finding. |
| 2 | AR aging by customer | Open balance in current, 1-30, 31-60, 61-90 and 90+ day buckets |
| 3 | Customers with no invoice in 12 months | Cleanup and win-back list |

All three are `SELECT` only. Nothing is written.

## Run them

Paste a query from [`queries.sql`](queries.sql) into any SuiteQL tool: the SuiteQL Query Tool SuiteApp, a Suitelet using `N/query`, or the SuiteTalk REST query endpoint. Field availability depends on your account's features and your role.

## Want more?

The **[NetSuite Saved Search Playbook](https://rlangdon.gumroad.com/l/netsuite-saved-search-playbook)** has 15 saved searches with the exact criteria, result columns and formulas, covering receivables, payables, sales, purchasing and inventory, data quality, and access and change tracking, plus a troubleshooting section for when numbers look wrong.

Prefer to have it done for you? I take NetSuite admin and reporting work on [Upwork](https://www.upwork.com/freelancers/~0153da32a637b24265).

## License

MIT. By Richard Langdon.
