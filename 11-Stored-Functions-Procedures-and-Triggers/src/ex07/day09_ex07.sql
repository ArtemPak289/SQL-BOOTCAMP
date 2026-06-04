CREATE OR REPLACE FUNCTION func_minimum(VARIADIC arr numeric[])
RETURNS numeric AS $$
    SELECT min(val) FROM unnest(arr) val;
$$ LANGUAGE sql;
