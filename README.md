# SQL Job Application Tracker

A relational MySQL project built to track job applications, target companies, interview dates, and application pipeline status.

## Database Structure

### `companies`
- `company_id` (`INT`, Primary Key, `AUTO_INCREMENT`)
- `company_name` (`VARCHAR`, `NOT NULL`)
- `city` (`VARCHAR`)

### `job_applications`
- `app_id` (`INT`, Primary Key, `AUTO_INCREMENT`)
- `company_id` (`INT`, Foreign Key referencing `companies(company_id)`)
- `role_title` (`VARCHAR`, `NOT NULL`)
- `status` (`VARCHAR`, `NOT NULL`, `CHECK (status IN ('applied', 'interview', 'offer', 'rejected'))`)
- `applied_date` (`DATE`, `NOT NULL`)
- `interview_date` (`DATE`, `CHECK (interview_date >= applied_date)`)

## Queries Included in `job_tracker.sql`
- **Joins:** `INNER JOIN`, `LEFT JOIN`, and `RIGHT JOIN`
- **Analytical Queries (Queries 1–10):** Filtering missing/scheduled interview dates (`IS NULL` / `IS NOT NULL`), date range filtering (`BETWEEN` and comparison operators), `GROUP BY`, `HAVING`, `COUNT()`, `MIN()`, `MAX()`, and conditional `LEFT JOIN` counts.
-
