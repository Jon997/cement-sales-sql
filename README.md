# Cement sales analysis in SQL

Five business questions about 3,000 sales, answered with PostgreSQL.

## Main findings

- **81% of revenue can't be linked to a named salesperson.** 81 of the 100 people who made sales are missing from the `salesman` table, so reports on individual performance can't be trusted yet.
- **Services are 16% of sales but only 1.4% of revenue.**
- **No single product dominates.** The top five are within about 3% of each other.
- **10 of the 19 named salespeople beat their department's average.** The best is 39% above hers.

## A trap in the data

Each product appears three times in `items`, once for each price version. Joining without `is_actual = 1` counts every product sale three times and turns 1.79 billion into 5.38 billion.

## Files

| File | What it does |
|---|---|
| [create_tables.sql](create_tables.sql) | Creates the five tables |
| [analysis.sql](analysis.sql) | The five questions, queries and answers |
| [data](data) | The CSV files |

SQL used: joins, `left join`, `case`, CTEs and window functions.

## Run it

Create a database, run `create_tables.sql`, and import the CSV files with headers on. Import `departments` before `salesman`.

Data: a practice dataset from my SQL for Data Analysis course at HSE University, shared with the teacher's permission. The currency isn't stated.

**Jonas Mendy**, master's student in Data Analytics for Business and Economics