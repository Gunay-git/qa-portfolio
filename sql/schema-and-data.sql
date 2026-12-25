-- QA practice database: sports court bookings.
-- All records are fictional. Some records intentionally violate business rules.
-- SQLite 3.x. Run this script only against a new, empty database.

PRAGMA foreign_keys = ON;
BEGIN;

CREATE TABLE users (
    user_id INTEGER PRIMARY KEY,
    email TEXT NOT NULL UNIQUE
);

CREATE TABLE courts (
    court_id INTEGER PRIMARY KEY,
    court_name TEXT NOT NULL UNIQUE
);

CREATE TABLE bookings (
    booking_id INTEGER PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    court_id INTEGER NOT NULL REFERENCES courts(court_id),
    start_time TEXT NOT NULL,
    end_time TEXT NOT NULL,
    status TEXT NOT NULL CHECK (status IN ('confirmed', 'cancelled', 'pending')),
    deposit_due_cents INTEGER NOT NULL CHECK (deposit_due_cents > 0)
    -- Duration and overlap rules are checked by QA queries, not enforced here.
);

CREATE TABLE payments (
    payment_id INTEGER PRIMARY KEY,
    booking_id INTEGER NOT NULL REFERENCES bookings(booking_id),
    amount_cents INTEGER NOT NULL CHECK (amount_cents > 0),
    status TEXT NOT NULL CHECK (status IN ('paid', 'failed', 'refunded'))
);

INSERT INTO users VALUES
    (1, 'player1@example.invalid'),
    (2, 'player2@example.invalid'),
    (3, 'player3@example.invalid'),
    (4, 'player4@example.invalid'),
    (5, 'player5@example.invalid');

INSERT INTO courts VALUES
    (1, 'Court A'), (2, 'Court B'), (3, 'Court C');

INSERT INTO bookings VALUES
    (101, 1, 1, '2026-01-15 09:00', '2026-01-15 10:00', 'confirmed', 3000),
    (102, 2, 1, '2026-01-15 10:00', '2026-01-15 11:00', 'confirmed', 3000),
    (103, 3, 1, '2026-01-15 10:30', '2026-01-15 11:30', 'confirmed', 3000),
    (104, 1, 2, '2026-01-15 12:00', '2026-01-15 13:00', 'cancelled', 3000),
    (105, 2, 2, '2026-01-15 14:00', '2026-01-15 15:00', 'confirmed', 3000),
    (106, 3, 2, '2026-01-15 16:00', '2026-01-15 17:00', 'confirmed', 3000),
    (107, 4, 1, '2026-01-15 12:00', '2026-01-15 13:00', 'confirmed', 3000),
    (108, 4, 2, '2026-01-15 18:00', '2026-01-15 19:00', 'pending',   3000),
    (109, 1, 1, '2026-01-15 15:00', '2026-01-15 14:00', 'confirmed', 3000),
    (110, 2, 2, '2026-01-15 19:00', '2026-01-15 20:00', 'cancelled', 3000);

INSERT INTO payments VALUES
    (201, 101, 3000, 'paid'),
    (202, 102, 3000, 'paid'),
    (203, 103, 3000, 'paid'),
    (204, 104, 3000, 'paid'),
    (205, 105, 3000, 'failed'),
    (206, 106, 3000, 'paid'),
    (207, 106, 3000, 'paid'),
    (208, 107, 2000, 'paid'),
    (209, 109, 3000, 'paid'),
    (210, 110, 3000, 'refunded');

COMMIT;
