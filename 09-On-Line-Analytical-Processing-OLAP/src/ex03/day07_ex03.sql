WITH orders AS (
    SELECT pz.name,
           COUNT(*) AS count
    FROM person_order po
    JOIN menu m ON m.id = po.menu_id
    JOIN pizzeria pz ON pz.id = m.pizzeria_id
    GROUP BY pz.name
),
visits AS (
    SELECT pz.name,
           COUNT(*) AS count
    FROM person_visits pv
    JOIN pizzeria pz ON pz.id = pv.pizzeria_id
    GROUP BY pz.name
)
SELECT COALESCE(o.name, v.name) AS name,
       COALESCE(o.count, 0) + COALESCE(v.count, 0) AS total_count
FROM orders o
FULL JOIN visits v ON o.name = v.name
ORDER BY total_count DESC, name ASC;
