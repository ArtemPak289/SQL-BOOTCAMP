CREATE OR REPLACE FUNCTION fnc_fibonacci(pstop integer DEFAULT 10)
RETURNS TABLE (fnc_fibonacci bigint) AS $$
WITH RECURSIVE fib(val, next_val) AS (
    VALUES (0::bigint, 1::bigint)
  UNION ALL
    SELECT next_val, val + next_val
    FROM fib
    WHERE next_val < pstop
)
SELECT val FROM fib;
$$ LANGUAGE sql;
