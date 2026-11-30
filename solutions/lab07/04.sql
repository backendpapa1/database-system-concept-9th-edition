SELECT d.delivery_id, c.name, c.vehicle_type FROM delivery d, courier c WHERE d.courier_id = c.courier_id ORDER BY d.delivery_id;
