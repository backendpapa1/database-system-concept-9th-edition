# Airline — Traffic and Revenue Totals

Counts, sums, averages, GROUP BY and HAVING over the airline database.

**Dataset:** `chapter3/datasets/airline/`

| Table | Columns |
|---|---|
| `airport` | code, name, city, country |
| `flight` | flight_id, flight_no, origin, destination, departs_at, arrives_at, aircraft, base_price |
| `passenger` | passenger_id, name, email, phone, country |
| `booking` | booking_id, passenger_id, flight_id, booked_at, seat, fare, status |
| `payment` | payment_id, booking_id, amount, method, paid_at |

**Lab schema:** `drill32` (created and loaded by `./setup/install.sh`).

**Book sections:** 3.7.

## Workflow

```bash
cd chapter3/lab32-airline-aggregates
./shell.sh
# fill in tasks/01.sql ... tasks/05.sql
./check.sh
```

## Tasks

1. Count flights per origin.
   Columns: origin | n. Order by origin ascending.
2. Show total payments per method.
   Columns: method | total. Order by method ascending.
3. Show the average base_price per aircraft, rounded to 2 decimals.
   Columns: aircraft | avg_price. Order by aircraft ascending.
4. List passengers with more than 1 booking.
   Columns: name | n. Order by n descending, then name ascending.
5. Show total revenue per flight, using payments.
   Columns: flight_id | flight_no | revenue. Order by revenue descending, then flight_id ascending.

One query per task file. Every multi-row task must end with `ORDER BY`;
the checker compares rows in order.
