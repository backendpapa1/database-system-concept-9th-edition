# Airline — Network Review

A mixed report: revenue by destination, repeat passengers, unpaid flights, and aircraft stats.

**Dataset:** `chapter3/datasets/airline/`

| Table | Columns |
|---|---|
| `airport` | code, name, city, country |
| `flight` | flight_id, flight_no, origin, destination, departs_at, arrives_at, aircraft, base_price |
| `passenger` | passenger_id, name, email, phone, country |
| `booking` | booking_id, passenger_id, flight_id, booked_at, seat, fare, status |
| `payment` | payment_id, booking_id, amount, method, paid_at |

**Lab schema:** `drill35` (created and loaded by `./setup/install.sh`).

**Book sections:** 3.3.2, 3.7, 3.8.

## Workflow

```bash
cd chapter3/lab35-airline-challenge
./shell.sh
# fill in tasks/01.sql ... tasks/05.sql
./check.sh
```

## Tasks

1. Show revenue per destination city.
   Columns: city | revenue. Order by revenue descending, then city ascending.
2. List passengers who have booked more than one flight.
   Columns: name | n. Order by n descending, then name ascending.
3. List flights that have no payment.
   Columns: flight_id | flight_no. Order by flight_id ascending.
4. Find the route(s) (origin, destination) with the most bookings.
   Columns: origin | destination | n. Order by origin, then destination.
5. For each aircraft, show the number of flights and the average base_price rounded to 2 decimals.
   Columns: aircraft | n | avg_price. Order by aircraft ascending.

One query per task file. Every multi-row task must end with `ORDER BY`;
the checker compares rows in order.
