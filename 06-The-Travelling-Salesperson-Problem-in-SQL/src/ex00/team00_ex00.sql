-- Create nodes table representing the graph edges
CREATE TABLE IF NOT EXISTS nodes (
    point1 VARCHAR NOT NULL,
    point2 VARCHAR NOT NULL,
    cost INTEGER NOT NULL
);

-- Insert graph data
INSERT INTO nodes (point1, point2, cost)
SELECT * FROM (VALUES
('a', 'b', 10),
('b', 'a', 10),
('a', 'c', 15),
('c', 'a', 15),
('a', 'd', 20),
('d', 'a', 20),
('b', 'd', 25),
('d', 'b', 25),
('d', 'c', 30),
('c', 'd', 30),
('b', 'c', 35),
('c', 'b', 35)
) AS edges(src, dst, weight)
WHERE NOT EXISTS (
    SELECT 1 FROM nodes WHERE point1 = src AND point2 = dst
);

-- Find the cheapest tours starting from 'a'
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
), complete AS (
    SELECT total_cost, tour,
           MIN(total_cost) OVER () AS cheapest
    FROM tours
    WHERE cardinality(tour) = 5
)
SELECT total_cost, tour
FROM complete
WHERE total_cost = cheapest
ORDER BY total_cost, tour;
