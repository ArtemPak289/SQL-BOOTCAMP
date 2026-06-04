# Module 09: On-Line Analytical Processing (OLAP)

This module implements window functions and advanced multi-dimensional grouping sets to analyze trends and perform partition-level computation.

## 🧠 Key Learnings
- Building window functions (`OVER (PARTITION BY ... ORDER BY ...)`).
- Utilizing window frame specifications (`ROWS BETWEEN ...`).
- Ranking datasets using `ROW_NUMBER()`, `RANK()`, and `DENSE_RANK()`.
- Capturing relative offsets with `LAG()` and `LEAD()`.
- Generating multi-dimensional aggregation tables using `CUBE` and `ROLLUP`.
- Formatting output nulls during grouping sets aggregation using `GROUPING`.

## 📂 Subdirectory Structure
- `/src`: Contains analytical query files (`day07_ex00.sql` to `day07_ex09.sql`).
