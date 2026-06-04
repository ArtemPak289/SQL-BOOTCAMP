select
    p.name,
    m.pizza_name,
    m.price,
    (m.price - (m.price * pd.discount / 100))::double precision as discount_price,
    piz.name as pizzeria_name
from person_order po
join person p on po.person_id = p.id
join menu m on po.menu_id = m.id
join pizzeria piz on m.pizzeria_id = piz.id
join person_discounts pd on po.person_id = pd.person_id and m.pizzeria_id = pd.pizzeria_id
order by p.name, m.pizza_name;
