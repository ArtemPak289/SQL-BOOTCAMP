CREATE OR REPLACE FUNCTION fnc_person_visits_and_eats_on_date(
    pperson varchar DEFAULT 'Dmitriy',
    pprice numeric DEFAULT 500,
    pdate date DEFAULT '2022-01-08'
)
RETURNS TABLE (
    pizzeria_name varchar
) AS $$
BEGIN
    RETURN QUERY
    SELECT DISTINCT piz.name
    FROM pizzeria piz
    JOIN person_visits pv ON piz.id = pv.pizzeria_id
    JOIN person per ON pv.person_id = per.id
    JOIN menu m ON piz.id = m.pizzeria_id
    WHERE per.name = pperson
      AND pv.visit_date = pdate
      AND m.price < pprice;
END;
$$ LANGUAGE plpgsql;
