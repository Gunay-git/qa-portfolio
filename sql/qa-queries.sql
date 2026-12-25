-- SQL testing examples for SQLite.
-- Q01-Q04 and Q12 inspect data; Q05-Q11 check business/data-integrity rules.
-- All dates use the same fixed ISO format (YYYY-MM-DD HH:MM).

-- Q01: List confirmed bookings (SELECT, WHERE).
SELECT booking_id, status
FROM bookings
WHERE status = 'confirmed'
ORDER BY booking_id;

-- Q02: Inspect booking totals by status (GROUP BY, COUNT).
SELECT status, COUNT(*) AS booking_count
FROM bookings
GROUP BY status
ORDER BY status;

-- Q03: Show users and courts for selected bookings (INNER JOIN).
SELECT b.booking_id, u.email, c.court_name
FROM bookings AS b
JOIN users AS u ON u.user_id = b.user_id
JOIN courts AS c ON c.court_id = b.court_id
WHERE b.booking_id IN (101, 102, 103)
ORDER BY b.booking_id;

-- Q04: Find users with no booking history (LEFT JOIN, IS NULL).
SELECT u.user_id
FROM users AS u
LEFT JOIN bookings AS b ON b.user_id = u.user_id
WHERE b.booking_id IS NULL
ORDER BY u.user_id;

-- Q05: Confirmed bookings without a successful deposit (NOT EXISTS).
SELECT b.booking_id
FROM bookings AS b
WHERE b.status = 'confirmed'
  AND NOT EXISTS (
      SELECT 1
      FROM payments AS p
      WHERE p.booking_id = b.booking_id AND p.status = 'paid'
  )
ORDER BY b.booking_id;

-- Q06: Multiple successful deposits for a booking (HAVING).
SELECT booking_id, COUNT(*) AS successful_payments
FROM payments
WHERE status = 'paid'
GROUP BY booking_id
HAVING COUNT(*) > 1
ORDER BY booking_id;

-- Q07: Successful deposits with the wrong amount.
SELECT b.booking_id, p.payment_id, p.amount_cents, b.deposit_due_cents
FROM bookings AS b
JOIN payments AS p ON p.booking_id = b.booking_id
WHERE p.status = 'paid'
  AND p.amount_cents <> b.deposit_due_cents
ORDER BY b.booking_id, p.payment_id;

-- Q08: Cancelled bookings with an unrefunded successful deposit.
SELECT b.booking_id, p.payment_id
FROM bookings AS b
JOIN payments AS p ON p.booking_id = b.booking_id
WHERE b.status = 'cancelled' AND p.status = 'paid'
ORDER BY b.booking_id, p.payment_id;

-- Q09: Overlapping confirmed bookings on the same court (self JOIN).
-- Half-open time intervals: a booking ending at the next start is valid.
SELECT a.booking_id AS booking_a, b.booking_id AS booking_b, a.court_id
FROM bookings AS a
JOIN bookings AS b
  ON a.court_id = b.court_id
 AND a.booking_id < b.booking_id
WHERE a.status = 'confirmed'
  AND b.status = 'confirmed'
  AND a.start_time < a.end_time
  AND b.start_time < b.end_time
  AND a.start_time < b.end_time
  AND b.start_time < a.end_time
ORDER BY booking_a, booking_b;

-- Q10: Invalid time intervals.
SELECT booking_id, start_time, end_time
FROM bookings
WHERE end_time <= start_time
ORDER BY booking_id;

-- Q11: Foreign-key integrity (SQLite-specific).
PRAGMA foreign_key_check;

-- Q12: Deposit status for each confirmed booking (LEFT JOIN, CASE, SUM).
SELECT b.booking_id,
       COALESCE(SUM(p.amount_cents), 0) AS paid_cents,
       CASE
           WHEN COUNT(p.payment_id) = 0 THEN 'missing'
           WHEN COUNT(p.payment_id) > 1 THEN 'duplicate'
           WHEN SUM(p.amount_cents) <> b.deposit_due_cents THEN 'wrong amount'
           ELSE 'correct'
       END AS deposit_check
FROM bookings AS b
LEFT JOIN payments AS p
  ON p.booking_id = b.booking_id AND p.status = 'paid'
WHERE b.status = 'confirmed'
GROUP BY b.booking_id, b.deposit_due_cents
ORDER BY b.booking_id;
