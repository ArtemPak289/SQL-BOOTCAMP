WITH date_series AS (
    SELECT gs::date AS d
    FROM generate_series('2022-01-01'::date, '2022-01-10'::date, '1 day') AS gs
)
SELECT ds.d AS missing_date
FROM date_series ds
LEFT JOIN person_visits pv ON ds.d = pv.visit_date
    AND (pv.person_id = 1 OR pv.person_id = 2)
WHERE pv.id IS NULL
ORDER BY missing_date;
