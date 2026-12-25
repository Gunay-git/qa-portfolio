# SQL Testing — Sports Court Booking

A hands-on QA database testing exercise using SQLite. The goal is to verify
booking and payment data, identify business-rule violations, and demonstrate
how SQL supports manual and API testing.

**Scope:** This is a fictional training database, not an employer's production
system. All records are synthetic; six business-rule violations are deliberately
included. No external service or real payment system is accessed.

## Database structure

| Table | Purpose | Rows |
|---|---|---:|
| users | Test users with fictional email addresses | 5 |
| courts | Sports courts | 3 |
| bookings | Court reservations, time intervals and status | 10 |
| payments | Deposit records and payment status | 10 |

Relationships:
- users 1 → many bookings
- courts 1 → many bookings
- bookings 1 → many payments

The schema enforces primary keys, foreign keys, unique email addresses and
allowed status values. Other business rules are deliberately left to the QA
queries so that they can detect invalid fixture data.

## How to run locally

1. Install SQLite 3 if necessary (macOS usually includes it).
2. Open a terminal in this directory.
3. Run the following commands against a fresh, empty database:

```bash
sqlite3 qa_demo.db < schema-and-data.sql
sqlite3 -header -column qa_demo.db < qa-queries.sql
```

Alternatively, execute both scripts in a single in-memory SQLite session:

```bash
sqlite3 -header -column :memory: ".read schema-and-data.sql" ".read qa-queries.sql"
```

The scripts are not designed to be rerun against an existing database; use
a new database or the in-memory command to reset the exercise. The queries
are read-only. Monetary amounts are represented as integer cents to avoid
floating-point rounding differences. Times use a fixed local-time format.

## Data exploration

| ID | Query | Observed result |
|---|---|---|
| Q01 | List confirmed bookings | 7 bookings: 101, 102, 103, 105, 106, 107, 109 |
| Q02 | Count reservations by status | Cancelled: 2; confirmed: 7; pending: 1 |
| Q03 | Join bookings with users and courts | 101 → user 1, 102 → user 2, 103 → user 3; all Court A |
| Q04 | Find users with no bookings | User 5 |
| Q12 | Classify confirmed booking deposits | Correct: 101, 102, 103, 109; missing: 105; duplicate: 106; wrong amount: 107 |

Q12 checks only deposit status. For example, booking 109 has a correct deposit
but an invalid time interval (Q10).

## Business-rule and integrity checks

For each check below, the expected result in a clean, valid database is zero
rows. A returned row indicates a violation. In this training dataset, the
expected fixture results include six deliberately invalid scenarios.

| ID | Business rule | Expected fixture violation | Actual result | Check |
|---|---|---|---|---|
| Q05 | A confirmed booking must have a successful deposit | Booking 105 | 105 | Pass |
| Q06 | A booking must not have multiple successful deposits | Booking 106 | 106: 2 paid records | Pass |
| Q07 | A successful deposit must match the required amount | Booking 107 | 107: 2,000 instead of 3,000 cents | Pass |
| Q08 | A cancelled booking must not retain an unrefunded paid deposit | Booking 104 | 104: payment 204 | Pass |
| Q09 | Confirmed bookings on the same court must not overlap | Bookings 102 and 103 | Pair 102/103, court 1 | Pass |
| Q10 | End time must be later than start time | Booking 109 | 109: 15:00–14:00 | Pass |
| Q11 | Foreign keys must reference existing rows | None | No rows | Pass |

**Pass** means the query returned exactly the anticipated fixture result,
not that the simulated application has no defects.

### Boundary and control examples

- Bookings 101 and 102 touch at 10:00 but do not overlap.
- Booking 103 overlaps booking 102, so Q09 returns this pair once.
- Booking 105 has a failed payment, which does not count as a deposit.
- Booking 110 is cancelled but its deposit has been refunded, so Q08 does
  not flag it.
- Booking 108 is pending; a missing deposit is allowed at this stage.

Payment status in this simplified model reflects the current state of each
deposit record; refund transaction history is outside the exercise scope.

## Execution summary

- Engine: SQLite 3.43.2.
- Queries executed: 12.
- Business/data-integrity checks: 7.
- Controlled violations detected: 6.
- Foreign-key violations detected: 0.
- All observed results matched the expected fixture results.

## Skills demonstrated

SELECT, WHERE, ORDER BY, INNER JOIN, LEFT JOIN, self JOIN, GROUP BY, HAVING,
COUNT, SUM, CASE, COALESCE, NOT EXISTS, and relational data integrity.
