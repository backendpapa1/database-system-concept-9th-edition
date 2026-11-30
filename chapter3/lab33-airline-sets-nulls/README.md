# Airline — Airports, Sets, and NULLs

Set operations over origins and destinations, plus a NULL check on passengers.

**Dataset:** `chapter3/datasets/airline/`

| Table | Columns |
|---|---|
| `airport` | code, name, city, country |
| `flight` | flight_id, flight_no, origin, destination, departs_at, arrives_at, aircraft, base_price |
| `passenger` | passenger_id, name, email, phone, country |
| `booking` | booking_id, passenger_id, flight_id, booked_at, seat, fare, status |
| `payment` | payment_id, booking_id, amount, method, paid_at |

**Lab schema:** `drill33` (created and loaded by `./setup/install.sh`).

**Book sections:** 3.5, 3.6.

## Workflow

```bash
cd chapter3/lab33-airline-sets-nulls
./shell.sh
# fill in tasks/01.sql ... tasks/05.sql
./check.sh
```

## Tasks

1. List airport codes that are both an origin and a destination.
   Use INTERSECT.
   Columns: code. Order by code ascending.
2. List airport codes that are only destinations.
   Use EXCEPT.
   Columns: code. Order by code ascending.
3. List every airport code that is either an origin or a destination, once each.
   Columns: code. Order by code ascending.
4. List every airport code value from origin and from destination, keeping duplicates.
   Columns: code. Order by code ascending.
5. List passengers with no phone number.
   Columns: name | country. Order by name ascending.

One query per task file. Every multi-row task must end with `ORDER BY`;
the checker compares rows in order.
