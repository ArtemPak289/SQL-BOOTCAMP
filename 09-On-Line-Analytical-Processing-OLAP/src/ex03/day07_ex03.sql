WITH actions AS (
    SELECT m.pizzeria_id, COUNT(*) AS n
    FROM person_order po JOIN menu m ON m.id = po.menu_id
    GROUP BY m.pizzeria_id
    UNION ALL
    SELECT pizzeria_id, COUNT(*) FROM person_visits GROUP BY pizzeria_id
)
SELECT p.name, SUM(a.n)::bigint AS total_count
FROM actions a JOIN pizzeria p ON p.id = a.pizzeria_id
GROUP BY p.id, p.name
ORDER BY total_count DESC, name ASC;
