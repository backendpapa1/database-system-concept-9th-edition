# Airline — Departure Board Basics

Single-table filters and ordering over airports, flights, passengers, bookings, and payments.

**Dataset:** `chapter3/datasets/airline/`

| Table | Columns |
|---|---|
| `airport` | code, name, city, country |
| `flight` | flight_id, flight_no, origin, destination, departs_at, arrives_at, aircraft, base_price |
| `passenger` | passenger_id, name, email, phone, country |
| `booking` | booking_id, passenger_id, flight_id, booked_at, seat, fare, status |
| `payment` | payment_id, booking_id, amount, method, paid_at |

**Lab schema:** `drill30` (created and loaded by `./setup/install.sh`).

**Book sections:** 3.3.1, 3.4, 3.6.

## Workflow

```bash
cd chapter3/lab30-airline-select
./shell.sh
# fill in tasks/01.sql ... tasks/05.sql
./check.sh
```

## Tasks

1. List flights departing from LOS.
   Columns: flight_id | flight_no | departs_at. Order by departs_at ascending.
2. List passengers from Nigeria.
   Columns: name | country. Order by name ascending.
3. List each distinct aircraft once.
   Columns: aircraft. Order by aircraft ascending.
4. List confirmed bookings.
   Columns: booking_id | passenger_id. Order by booking_id ascending.
5. List card payments of at least 850000.
   Columns: payment_id | amount. Order by amount descending, then payment_id ascending.

One query per task file. Every multi-row task must end with `ORDER BY`;
the checker compares rows in order.
