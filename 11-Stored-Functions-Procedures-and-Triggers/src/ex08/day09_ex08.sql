CREATE OR REPLACE FUNCTION fnc_fibonacci(pstop integer DEFAULT 10)
RETURNS TABLE (fnc_fibonacci bigint) AS $$
WITH RECURSIVE fib(val, next_val) AS (
    SELECT 0::bigint, 1::bigint WHERE pstop > 0
    -- The sequence excludes the stop value.
  UNION ALL
    SELECT next_val, val + next_val
    FROM fib
    WHERE next_val < pstop
)
SELECT val FROM fib;
$$ LANGUAGE sql;
