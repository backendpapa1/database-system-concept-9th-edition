SELECT payment_id, amount FROM payment WHERE method = 'card' AND amount >= 850000 ORDER BY amount DESC, payment_id;
