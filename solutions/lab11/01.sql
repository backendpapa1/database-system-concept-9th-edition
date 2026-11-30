SELECT r.name, sum(o.total_amount) AS revenue FROM restaurant r, orders o WHERE r.restaurant_id = o.restaurant_id AND o.status = 'delivered' GROUP BY r.name ORDER BY revenue DESC, r.name;
