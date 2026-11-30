SELECT m.name, sum(oi.quantity) AS total_qty FROM menu_item m, order_item oi WHERE m.item_id = oi.item_id GROUP BY m.name ORDER BY total_qty DESC, m.name;
