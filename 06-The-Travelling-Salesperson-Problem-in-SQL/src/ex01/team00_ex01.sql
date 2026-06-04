WITH RECURSIVE tours AS (
    -- Anchor: start from 'a' to any connected node
    SELECT 
        point2 AS current_node,
        cost AS total_cost,
        ARRAY[point1, point2]::text[] AS tour
    FROM nodes
    WHERE point1 = 'a'

    UNION ALL

    -- Recursive step: traverse to next unvisited node, or back to 'a' if all visited
    SELECT 
        r.point2 AS current_node,
        t.total_cost + r.cost AS total_cost,
        (t.tour || r.point2)::text[] AS tour
    FROM tours t
    JOIN nodes r ON t.current_node = r.point1
    WHERE 
        (cardinality(t.tour) < 4 AND NOT (r.point2 = ANY(t.tour)))
        OR
        (cardinality(t.tour) = 4 AND r.point2 = 'a')
)
SELECT 
    total_cost,
    tour
FROM tours
WHERE cardinality(tour) = 5
  AND (
      total_cost = (
          SELECT MIN(total_cost)
          FROM tours
          WHERE cardinality(tour) = 5
      )
      OR
      total_cost = (
          SELECT MAX(total_cost)
          FROM tours
          WHERE cardinality(tour) = 5
      )
  )
ORDER BY total_cost, tour;
