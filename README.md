## EventHive

## Project Overview
EventHive is an event creation and booking database created with PostgreSQL. It has 3 relational tables. The project can show Booking history, Events that has no bookings, Available tech events and Report on Ticket sales and Revenue.

## Design Considerations
- The Database has 3 tables: `users`, `bookings`, `events`
- There are 2 types of users: `attendee` and `organizer` which are added using `CHECK` constraints.
- Users(both) can book any events multiple times but the `organizer` can not book their own events .
- `CHECK` constraints are added for Available seats in events tables, so that the seat count doesn't go below 0 and stays less than or equal to the total number of seats.
- `NUMERIC` type with upto 2 decimal places is used to store the monetary values and `CHECK` constraints to check if the price is greater than or equal to 0.
- Bookings table have 2 status: `confirmed` and `cancelled` which are also added using `CHECK` constraints.
- All 3 tables have `created_at` and `updated_at` as `TIMESTAMPTZ` with default value. `updated_at` updates whenever a data in a row is updated.
- SQL keywords are written as UPPERCASE and every query uses short aliases for table names. 

## Database Tables
### Users Table
Stores user information

Attributes:
- id (Primary key, auto generated)
- name (required)
- email (unique)
- password (required, hashed)
- role (attendee or organizer. Default is attendee)
- created_at (Default is the time when data is inserted)
- updated_at (Default is the time when data is inserted)

### Events Table
Stores the events

Attributes:

- id (Primary key, auto generated)
- organizer_id (Foreign key. Links to users table)
- title (required)
- description (required)
- category (required)
- date (required)
- location (required)
- total_seats (required and greater than 0)
- available_seats (required, greater than or equal to 0 and less or equal to total_seats)
- price (required and greater than or equal to 0)
- created_at (Default is the time when data is inserted)
- updated_at (Default is the time when data is inserted)


### Bookings Table
Stores booking information

Attribute:
- id (Primary key, auto generated)
- event_id (Foreign key. Links to events table)
- attendee_id (Foreign key. Links to users table)
- tickets_booked (required and greater or equal to 1)
- total_price (required and greater or equal to 0)
- status (confirmed or cancelled. Default is confirmed)
- created_at (Default is the time when data is inserted)
- updated_at (Default is the time when data is inserted)

## Table Relationships
| Relationship | Forward | Reverse | Meaning |
|---|:---:|:---:|---|
| Users → Events | 1:N | N:1 | An organizer can run zero or more events. Each event has one organizer. |
| Users → Bookings | 1:N | N:1 | A user can make zero or more bookings. Each booking belongs to one user. |
| Events → Bookings | 1:N | N:1 | An event can have zero or more bookings. Each booking is for one event. |

Attendance is M:N. A user can attend many events, and an event can have many attendees. This is implemented through the last 2 relationships (Users → Bookings, Events → Bookings) above.

## ERD
[EventHive ERD Link](https://drawsql.app/teams/backend-153/diagrams/eventhive)

## queries.sql Explanation
All four queries are written in the queries.sql file, in order, and each one is labelled with a comment.

### Query 1 · Booking history
**Requirements:** <br>
Return the booking ID, attendee’s name, event ID, event title, ticket quantity, original booking total, and status for every booking. Include cancelled bookings and order by booking ID from lowest to highest.

**Explanation:** <br>
The 3 tables are joined using INNER JOIN. The bookings table is joined with users table using the attendee_id which is primary key (ID) in users table and with events table using the event_id which is primary key (ID) in events table. The query returns the data in ascending order by using the booking ID in bookings table.

### Query 2 · Events with no booking history
**Requirements:** <br>
Find events that have never received a booking. An event with only cancelled bookings still has booking history. Return the event ID, title, and category in ascending event ID order.

**Explanation:** <br>
The event ID, title and category is returned from the events table by checking the bookings table inside the NOT EXISTS clause. The subquery gets the events that have bookings (cancelled bookings are also part of bookings, so they are excluded too) and the NOT EXISTS clause removes those results and returns everything else, which are the events with no bookings.

### Query 3 · Available tech events
**Requirements:** <br>
Find events in the tech category that have at least one available seat and start on or after 1 February 2027 at 09:00 in Dhaka (2027-02-01 09:00:00+06). Use this fixed cutoff even if you run the query on another day. Return the event ID, title, available seats, and price. Sort by start time, then event ID, both ascending.

**Explanation:** <br>
The query returns event ID, title, available seats and price based on the condition inside the WHERE clause. It filters the result by checking 3 condition together. The data returned by the SELECT clause must be from 'tech' category, it should have at least 1 or more available seats and the event start date should be on or after 1 February 2027 at 09:00 (Dhaka time eg: +06). The returned result is first ordered by the start date and if 2 events have same date then they will be ordered by the event_id where the smaller event_id will be listed first.

### Query 4 · Ticket sales and revenue
**Requirements:** <br>
Report only events with more than two confirmed bookings. For each qualifying event, show its ID, title, number of confirmed bookings, total tickets sold, and revenue from confirmed bookings. Keep events with the same title separate. Show the highest revenue first. If two events have the same revenue, show the smaller event ID first.

**Explanation:** <br>
The query returns event ID, title, total confirmed bookings, total tickets sold and revenue generated for each event that has more than 2 'confirmed' booking. total confirmed bookings is calculated using Count(booking ID), total tickets sold is calculated using SUM(Booked tickets), revenue is calculated using SUM(Total price).
The Select query returns multiple booking with same event_id, WHERE clause filters out the 'cancelled' bookings before grouping and they are grouped by the event_id to remove the duplicates, the HAVING clause filters the data after grouping and show the aggregated values of confirmed_bookings, tickets_sold and revenue


## Viva Video link 
[Google Drive Video Folder](https://drive.google.com/drive/folders/1Yeu8xg-wZODY2w17lZvbFuAMhxTByMXq?usp=sharing)

## Conclusion
EventHive manages events and booking rules across three normalized PostgreSQL tables. It ensures accurate seat tracking and historical pricing. The ERD and reporting queries turn raw booking records into reliable insights on unbooked events, available sessions, and revenue.