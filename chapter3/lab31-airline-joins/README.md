# Airline — Routes and Bookings

Join flights to airports, bookings to passengers, and payments to bookings.

**Dataset:** `chapter3/datasets/airline/`

| Table | Columns |
|---|---|
| `airport` | code, name, city, country |
| `flight` | flight_id, flight_no, origin, destination, departs_at, arrives_at, aircraft, base_price |
| `passenger` | passenger_id, name, email, phone, country |
| `booking` | booking_id, passenger_id, flight_id, booked_at, seat, fare, status |
| `payment` | payment_id, booking_id, amount, method, paid_at |

**Lab schema:** `drill31` (created and loaded by `./setup/install.sh`).

**Book sections:** 3.3.2, 3.4.1.

## Workflow

```bash
cd chapter3/lab31-airline-joins
./shell.sh
# fill in tasks/01.sql ... tasks/05.sql
./check.sh
```

## Tasks

1. List flights with the origin city and destination city.
   Columns: flight_id | flight_no | origin city | destination city. Order by flight_id ascending.
2. List bookings with the passenger name and flight number.
   Columns: booking_id | passenger name | flight_no | status. Order by booking_id ascending.
3. List payments with the passenger name.
   Columns: payment_id | passenger name | amount. Order by payment_id ascending.
4. List distinct passengers who have booked a flight to LHR.
   Columns: name. Order by name ascending.
5. List every booking with the flight id, flight number, passenger name, and seat.
   Columns: flight_id | flight_no | passenger name | seat. Order by flight_id, then passenger name.

One query per task file. Every multi-row task must end with `ORDER BY`;
the checker compares rows in order.
