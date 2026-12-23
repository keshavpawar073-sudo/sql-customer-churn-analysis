# Customer Churn Early-Warning System (SQL Server / T-SQL)

## Business Problem
Overall customer churn can look stable while high-value accounts silently stop ordering. This project uses **Microsoft SQL Server (SSMS)** to identify high-value customers who haven't placed an order in **60+ days**, ranking total **Revenue at Risk** by customer segment.

## Tech Stack
- **Database:** Microsoft SQL Server (SSMS)
- **Language:** T-SQL (CTEs, Aggregations, `DATEDIFF`, `DATEADD`, `CAST`)

## Files in This Repository
- `01_setup_database.sql` — Creates the `CustomerChurnProject` database, models the `orders` schema, and seeds 15 realistic order records.
- `02_churn_analysis.sql` — Aggregates customer lifetime spend and flags high-value accounts (spend ≥ 10,000) inactive for 60+ days.

## Key Findings
| Customer Segment | At-Risk Customers | Revenue at Risk | Avg. Inactive Days |
| :--- | :---: | :---: | :---: |
| **Enterprise** | 3 | $975,000 | 76 |
| **Mid-Market** | 3 | $247,000 | 74 |
| **SMB** | 4 | $67,000 | 77 |
| **Total** | **10** | **$1.29M** | **74–77** |

## Actionable Business Recommendations
1. **Enterprise (3 accounts | $975K):** Immediate, personalized Account Manager outreach within 48 hours to review account health before renewal.
2. **Mid-Market (3 accounts | $247K):** Targeted check-in offer or product walkthrough to re-engage decision-makers.
3. **SMB (4 accounts | $67K):** Automated win-back email sequence with a small renewal incentive.

---
*Built as a Business Analyst portfolio project by Keshav Pawar.*
