-- EventHive · queries.sql
-- Database: PostgreSQL
-- Tables used: users, events, bookings

-- Query 1
-- Booking history: show every bookings with its booking ID, attendee's name, event ID, event title, tickets booked by that attendee, total price of the booked tickets and status for every booking.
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