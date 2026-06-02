# NSW Education Enrolment Database & Analytical Queries (SQL)

A relational database design and a set of analytical SQL queries for NSW school
enrolment and capacity data — demonstrating schema design, joins, aggregation,
window functions, and KPI calculation in standard SQL.

> **Tooling:** Standard SQL (runs on MySQL, Microsoft SQL Server, PostgreSQL,
> SQLite). Normalised schema · joins · GROUP BY/HAVING · subqueries · window functions.

## What it demonstrates
- **Database design:** a normalised schema (`region`, `school`, `enrolment`) with
  primary/foreign keys — a clean relational model.
- **Analytical SQL:** trend aggregation, multi-table joins, a capacity-utilisation
  KPI, a `LAG()` window function for year-on-year growth, and `HAVING`-filtered
  subqueries.

## Files
```
├── README.md
├── 01_schema.sql            # CREATE TABLE statements (the data model)
├── 02_sample_data.sql       # INSERT statements (illustrative sample data)
└── 03_analysis_queries.sql  # 5 analytical queries with comments
```

## Queries included
1. Total enrolments by year (overall trend).
2. Enrolments by region, latest year (join + aggregation).
3. Capacity utilisation by school — flags over-capacity schools (KPI + filter).
4. Year-on-year enrolment change per school (**window function**, `LAG`).
5. Regions with average utilisation above 95% (subquery + `HAVING`).

## How to run
```sql
-- In MySQL / SQL Server / PostgreSQL / SQLite:
-- 1) run 01_schema.sql   2) run 02_sample_data.sql   3) run 03_analysis_queries.sql
```
All statements use ANSI-standard SQL and have been verified to execute.

## About the data
Simulated, illustrative only; mirrors the structure of NSW school enrolment data
(data.NSW schools master dataset). Not official statistics.

## Tools & techniques
SQL · relational/normalised schema design · primary & foreign keys · joins ·
aggregation (GROUP BY/HAVING) · subqueries · window functions (LAG) · KPI design.
