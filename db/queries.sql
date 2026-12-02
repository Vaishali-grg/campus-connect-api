-- 1. All Tech events ordered by date
SELECT id, title, club, event_date, seats
FROM events
WHERE category = 'Tech'
ORDER BY event_date;

-- 2. Events with remaining seats
SELECT e.id, e.title, e.seats, COUNT(r.id)::int AS registered,
       (e.seats - COUNT(r.id)::int) AS seats_left
FROM events e
LEFT JOIN rsvps r ON r.event_id = e.id
GROUP BY e.id
HAVING (e.seats - COUNT(r.id)::int) > 0
ORDER BY e.event_date;

-- 3. Number of RSVPs per category
SELECT e.category, COUNT(r.id)::int AS total_rsvps
FROM events e
LEFT JOIN rsvps r ON r.event_id = e.id
GROUP BY e.category
ORDER BY total_rsvps DESC;

-- 4. Users and how many events they have RSVPed to
SELECT u.id, u.name, u.email, COUNT(r.id)::int AS rsvp_count
FROM users u
LEFT JOIN rsvps r ON r.user_id = u.id
GROUP BY u.id
ORDER BY rsvp_count DESC, u.id;

-- 5. Events with zero RSVPs
SELECT e.id, e.title, e.club, e.category
FROM events e
LEFT JOIN rsvps r ON r.event_id = e.id
WHERE r.id IS NULL
ORDER BY e.id;
