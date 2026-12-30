WITH stats AS (
    SELECT address,
           ROUND(MAX(age) - MIN(age)::numeric / NULLIF(MAX(age), 0), 2) AS formula,
           ROUND(AVG(age), 2) AS average
    FROM person
    GROUP BY address
)
SELECT address, formula, average, (formula > average)::text AS comparison
FROM stats
ORDER BY address;
