# Airline — Nested Questions

IN, NOT IN, scalar and correlated subqueries over the airline database.

**Dataset:** `chapter3/datasets/airline/`

| Table | Columns |
|---|---|
| `airport` | code, name, city, country |
| `flight` | flight_id, flight_no, origin, destination, departs_at, arrives_at, aircraft, base_price |
| `passenger` | passenger_id, name, email, phone, country |
| `booking` | booking_id, passenger_id, flight_id, booked_at, seat, fare, status |
| `payment` | payment_id, booking_id, amount, method, paid_at |

**Lab schema:** `drill34` (created and loaded by `./setup/install.sh`).

**Book sections:** 3.8.

## Workflow

```bash
cd chapter3/lab34-airline-subqueries
./shell.sh
# fill in tasks/01.sql ... tasks/05.sql
./check.sh
```

## Tasks

1. List flights whose base_price is above the average base_price.
   Columns: flight_id | flight_no | base_price. Order by flight_id ascending.
2. List passengers who have never booked a flight.
   Columns: name. Order by name ascending.
3. List distinct passengers who have booked a flight to LHR.
   Columns: name. Order by name ascending.
4. Find the flight(s) with the most bookings.
   Columns: flight_id | flight_no | n. Order by flight_id ascending.
5. List distinct passengers who have paid more than the average payment amount.
   Columns: name. Order by name ascending.

One query per task file. Every multi-row task must end with `ORDER BY`;
the checker compares rows in order.
