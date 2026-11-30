SELECT m.name, oi.quantity FROM order_item oi, menu_item m WHERE oi.order_id = 1003 AND oi.item_id = m.item_id ORDER BY m.name;
