# Who drives Northwind's revenue?

Ten business questions answered in MySQL on the Northwind sample database: 8 tables, 830 orders and 2,155 order lines.

![Three pages of the report](report/preview.png)

**[Read the report (PDF)](report/Northwind_Annual_Report_SQL.pdf)**

## What I found

- Revenue grew **119%** when 1998 is compared with the same dates in 1997. Full-year totals suggest a 29% drop, but only because the data stops on May 6, 1998.
- **30 of 89 customers** bring in 76% of revenue.
- One wine, Côte de Blaye, earns **11% of everything** and more than any of four whole categories.
- The top seller overall closed one of the ten biggest orders. Someone else closed four.

## The queries

| | Question | SQL used |
|---|---|---|
| Q1 | How much did we sell each year? | Join, `GROUP BY` |
| Q2 | Are we really growing? | Matching date ranges |
| Q3 | Who are our top 10 customers? | Three-table join, `LIMIT` |
| Q4 | Who beats the average customer? | Subqueries in `SELECT` and `HAVING` |
| Q5 | Which countries bring in over $50,000? | `HAVING` |
| Q6 | Which customers never ordered? | `LEFT JOIN`, `IS NULL` |
| Q7 | How much does each category earn? | Three-table join |
| Q8 | What sells best in each category? | Correlated `>= ALL` subquery |
| Q9 | How much does each employee sell? | Self-join for managers |
| Q10 | Who closed the biggest orders? | Correlated subquery in `WHERE` |

Revenue is always price at the time of sale × quantity × (1 − discount).

## Run it

You need MySQL 8 or MariaDB 10.6 or later.

```bash
bash run_all.sh -u root -p
```

This **drops and recreates** a database called `northwind`, adds eight foreign keys, runs all ten queries and saves the output to `results/`. To use another name: `DB=mydb bash run_all.sh -u root -p`.

`sql/02_data.sql` was converted from Microsoft's original script by `scripts/build_data.py`. My first version used a copy with three extra shippers (3,205 rows instead of 3,202). All ten results are the same on both.

## Credits

Data: [Northwind](https://github.com/microsoft/sql-server-samples/tree/master/samples/databases/northwind-pubs), copyright Microsoft, MIT License. The people and companies in it are invented.

I wrote the queries and used an AI assistant (Claude) to review them. I also used Claude to design the report, write the setup scripts and draft this page. Code is under the MIT License.
