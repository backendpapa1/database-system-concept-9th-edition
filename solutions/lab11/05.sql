SELECT c.name, count(*) AS total, count(d.delivered_at) AS completed FROM courier c, delivery d WHERE c.courier_id = d.courier_id GROUP BY c.name ORDER BY c.name;
