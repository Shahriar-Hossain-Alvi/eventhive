-- EventHive · queries.sql
-- Database: PostgreSQL
-- Tables used: users, events, bookings

-- Query 1
-- Booking history: Returns every bookings with its booking ID, attendee's name, event ID, event title, tickets booked by that attendee, total price of the booked tickets and status for every booking.
-- INNER JOIN across all three tables, oldest booking ID first.
SELECT
  b.id AS booking_id,
  u.name AS attendee_name,
  b.event_id,
  e.title AS event_title,
  b.tickets_booked,
  b.total_price,
  b.status
FROM
  bookings AS b
  INNER JOIN users AS u ON b.attendee_id = u.id
  INNER JOIN events AS e ON b.event_id = e.id
ORDER BY
  booking_id;

-- Query 2
-- Events with no booking history: Find events that have never received a booking. Cancelled bookings received bookings so they are excluded too. Returns event ID, title, and category in ascending event ID order
-- NOT EXISTS is used to get events with no bookings made
SELECT
  e.id AS event_id,
  e.title AS title,
  e.category AS category
FROM
  events AS e
WHERE
  NOT EXISTS (
    SELECT
      b.event_id
    FROM
      bookings AS b
    WHERE
      b.event_id = e.id
  )
ORDER BY
  event_id;



-- Query 3
-- Available tech events: Returns the 'tech' events with event ID, title, available seats, and price that have at least 1 available seat and start on or after 1 February 2027 at 09:00 in Dhaka (2027-02-01 09:00:00+06). Sorted by start time(date), then event ID, both ascending.
SELECT
  e.id AS event_id,
  e.title AS title,
  e.available_seats AS available_seats,
  e.price AS price
FROM
  events AS e
WHERE
  (
    e.category = 'tech'
    AND available_seats >= 1
    AND e.date >= '2027-02-01 09:00:00+06'
  )
ORDER BY
  e.date,
  event_id;


-- Query 4 
-- Ticket sales and revenue: Returns events with more than 2 confirmed bookings with its title,total confirmed booking count, total tickets sold and revenue. Shows the highest revenue first. If two events have the same revenue, shows the smaller event ID first.
SELECT
  e.id AS event_id,
  e.title AS title,
  COUNT(b.id) AS confirmed_bookings,
  SUM(b.tickets_booked) AS tickets_sold,
  SUM(b.total_price) AS revenue
FROM
  events AS e
  JOIN bookings AS b ON b.event_id = e.id
WHERE
  b.status = 'confirmed'
GROUP BY
  e.id
HAVING
  COUNT(e.id) > 2
ORDER BY
  revenue DESC,
  event_id ASC;