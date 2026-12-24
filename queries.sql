-- EventHive · queries.sql
-- Database: PostgreSQL
-- Tables used: users, events, bookings

-- Query 1
-- Booking history: Returns every bookings with its booking ID, attendee's name, event ID, event title, tickets booked by that attendee, total price of the booked tickets and status for every booking.
-- INNER JOIN across all three tables, oldest booking ID first.
SELECT
  b.id as booking_id,
  u.name as attendee_name,
  b.event_id,
  e.title as event_title,
  b.tickets_booked,
  b.total_price,
  b.status
FROM
  bookings as b
  INNER JOIN users as u ON b.attendee_id = u.id
  INNER JOIN events as e ON b.event_id = e.id
ORDER BY booking_id

-- Query 2
-- Events with no booking history: Find events that have never received a booking. Cancelled bookings received bookings so they are excluded too. Returns event ID, title, and category in ascending event ID order
-- INNER JOIN across all three tables, oldest booking ID first.
SELECT
  e.id as event_id,
  e.title as title,
  e.category as category
FROM
  events as e
WHERE
  NOT EXISTS (
    SELECT
      b.event_id
    FROM
      bookings as b
    WHERE
      b.event_id = e.id
  )
ORDER BY event_id;