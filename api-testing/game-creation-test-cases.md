# Game Creation — API Test Cases

## Scope

**Project:** Sploteam — sanitized portfolio sample  
**Feature:** Booking and creating open (partner-search) and closed games  
**Test level:** Functional API testing  
**Tools:** Swagger and an API client

This suite is adapted from practice notes dated August 2024, which describe booking, retrieving a booking by its reference, editing a game, creating an order, making a test deposit and retrieving information. The original notes also describe a mismatch between the Swagger request example and the accepted request body.

The steps and expected results have been formalized for clarity. Additional scenarios are explicitly labeled as proposed. No API calls or payment transactions were performed when preparing this suite. Original account credentials, hostnames, screenshots, booking references and entity IDs are excluded. Confirm the current API contract, prerequisites, validation rules and payment behavior before running the cases.

## Common preconditions and test data

- An authorized, non-production environment and a dedicated authenticated test account are available.
- A test ground, sport, supported format and available future time slot exist.
- Use synthetic references and environment-specific fixture IDs. Store secrets locally, not in the repository.
- Keep each case independent: create a fresh booking where required and remove test records using the approved cleanup process.
- Payment-related steps are permitted only in an isolated sandbox with test payment methods. Never use actual payment details, funds or live bookings.
- Priorities are suggested based on business impact; they are not original execution priorities.

## Test coverage

| ID | Test case | Type | Priority | Execution status |
| --- | --- | --- | --- | --- |
| GC-01 | Reserve an available time slot | Positive | High | Not executed |
| GC-02 | Retrieve a booking by its reference | Positive | High | Not executed |
| GC-03 | Create an open game with a valid sport format | Positive | High | Historical partial observation |
| GC-04 | Create a closed game | Positive | High | Not executed |
| GC-05 | Check the documented game-format field | Contract validation | High | Historical discrepancy |
| GC-06 | Create an order for a valid game | Positive | High | Not executed |
| GC-07 | Verify sandbox deposit and resulting game information | End-to-end | High | Not executed |
| GC-08 | Reject a booking without a ground ID | Negative, proposed | Medium | Not executed |
| GC-09 | Reject retrieval using an invalid booking reference | Negative, proposed | Medium | Not executed |

Here, "Not executed" means the case has not been verified in the current portfolio preparation. It does not assert that the original workflow was never tested.

## Detailed cases

### GC-01 — Reserve an available time slot

**Type:** Positive  
**Priority:** High  
**Preconditions:** Authenticated test account; available ground and future slot.  
**Test data:** Valid test ground ID, future start time, two available booking periods.

| Step | Action | Expected result |
| --- | --- | --- |
| 1 | Retrieve availability for the test ground and selected date. | A bookable slot is available. |
| 2 | Send the booking POST request using the valid ground ID, start time and period count. | Booking request succeeds according to the API contract. |
| 3 | Inspect the response. | A booking reference is returned and is usable for the next request. |

**Actual result:** Not recorded in the source notes for this individual case.  
**Status:** Not executed.

### GC-02 — Retrieve a booking by its reference

**Type:** Positive  
**Priority:** High  
**Preconditions:** A fresh booking exists; its reference was returned by the booking API.  
**Test data:** Booking reference from the precondition.

| Step | Action | Expected result |
| --- | --- | --- |
| 1 | Send the booking-details GET request with the valid reference. | Request succeeds. |
| 2 | Inspect the returned booking details. | Details refer to the correct booking; available ground and time information matches the original request. |

**Actual result:** Not recorded.  
**Status:** Not executed.

### GC-03 — Create an open game with a valid sport format

**Type:** Positive  
**Priority:** High  
**Preconditions:** A fresh booking exists, and the supported sport-format identifier is known.  
**Test data:** Open game / partner-search setting, valid sport and sport-format fixture IDs, supported player level and synthetic comment.

| Step | Action | Expected result |
| --- | --- | --- |
| 1 | Retrieve the booking using its valid reference. | The intended booking is returned. |
| 2 | Submit the game-edit POST request using the valid partner-search setting and sport-format field. | Request succeeds; the original notes expected HTTP 200. |
| 3 | Inspect the response and retrieve game information if supported. | Game is associated with the intended booking; visibility matches the open-game setting. Check for an order identifier where required by the API contract. |

**Actual result (historical):** HTTP 200 was reported after replacing the documented format field with the accepted sport-format field. The resulting visibility and order identifier were not independently confirmed in the notes.  
**Status:** Historical partial observation; not retested.

### GC-04 — Create a closed game

**Type:** Positive  
**Priority:** High  
**Preconditions:** A fresh booking exists; the current contract defines a supported closed-game setting.  
**Test data:** Valid sport and format fixture IDs, closed-game setting, synthetic comment.

| Step | Action | Expected result |
| --- | --- | --- |
| 1 | Retrieve the booking using its reference. | The intended booking is returned. |
| 2 | Submit the game-edit request with valid game settings and closed-game visibility. | Request succeeds according to the API contract. |
| 3 | Retrieve the game information. | The game is linked to the correct booking and its visibility is closed. |

**Actual result:** The source describes a closed-game workflow but does not record a verified result for these steps.  
**Status:** Not executed.

### GC-05 — Check the documented game-format field

**Type:** API contract / documentation validation  
**Priority:** High  
**Preconditions:** A fresh booking exists; the Swagger example and the current contract can be reviewed.  
**Test data:** Valid open-game parameters, with the documented game-format field and a supported format fixture value.

| Step | Action | Expected result |
| --- | --- | --- |
| 1 | Review the game-edit request example in Swagger. | The example defines fields and values compatible with the API contract. |
| 2 | Prepare a valid open-game request using the documented format field and appropriate fixture value. | Request conforms to the documented example. |
| 3 | Submit the request. | HTTP 200 is returned if the request is valid; any required order identifier is available as documented. |
| 4 | If the documented request fails, repeat with a fresh booking and the accepted format field from the verified contract. | A valid corrected request succeeds; any documentation mismatch is recorded. |

**Actual result (historical):** The Swagger example used `gameFormatId`, and the request returned HTTP 422 with a validation error indicating a missing format identifier. Replacing it with `sportFormatId` and using a supported value returned HTTP 200.  
**Status:** Historical documentation/API discrepancy; current behavior not retested.  
**Finding:** The documented request example and accepted request-body schema appeared inconsistent.

### GC-06 — Create an order for a valid game

**Type:** Positive  
**Priority:** High  
**Preconditions:** A valid game is linked to a fresh booking; a test order has not yet been created.  
**Test data:** Booking/game reference and any required order parameters from the current contract.

| Step | Action | Expected result |
| --- | --- | --- |
| 1 | Retrieve the game and confirm its data. | Game information matches the precondition. |
| 2 | Submit the order-creation request for that game. | The request succeeds and a test order can be identified. |
| 3 | Inspect the returned order information. | Order is associated with the intended game and account; payable amount and status, if exposed, match the contract and fixture. |

**Actual result:** Not recorded.  
**Status:** Not executed.

### GC-07 — Verify sandbox deposit and resulting game information

**Type:** End-to-end, positive  
**Priority:** High  
**Preconditions:** Sandbox payment integration is enabled; a test order is eligible for a simulated deposit.  
**Test data:** Test order identifier and approved sandbox payment method; no real money or cards.

| Step | Action | Expected result |
| --- | --- | --- |
| 1 | Retrieve the test order before the simulated deposit. | Order is in an eligible pre-payment state. |
| 2 | Submit the sandbox deposit request. | The simulated deposit succeeds according to the sandbox contract; no real funds are used. |
| 3 | Retrieve the test order and game information after confirmation. | Order reflects the simulated deposit; game and order identifiers remain consistent. |
| 4 | Clean up the test booking and order using the approved test procedure. | No unwanted test records or reservations remain. |

**Actual result:** The source names the deposit and information stages but does not record a verified result for these steps.  
**Status:** Not executed.

### GC-08 — Reject a booking without a ground ID

**Type:** Negative, proposed additional coverage  
**Priority:** Medium  
**Preconditions:** Authenticated test account; ground ID is required by the verified API contract.  
**Test data:** Valid future time and period count; omit the required ground ID.

| Step | Action | Expected result |
| --- | --- | --- |
| 1 | Prepare a booking request without the required ground ID. | Request body contains the intended omission and valid remaining fields. |
| 2 | Submit the booking request. | Request is rejected with the documented validation response. |
| 3 | Verify test account bookings, if supported. | No new booking is created. |

**Actual result:** Not available; proposed case.  
**Status:** Not executed.

### GC-09 — Reject retrieval using an invalid booking reference

**Type:** Negative, proposed additional coverage  
**Priority:** Medium  
**Preconditions:** Authenticated test account; an invalid synthetic reference is available.  
**Test data:** A fabricated reference not associated with any real or test booking.

| Step | Action | Expected result |
| --- | --- | --- |
| 1 | Submit the booking-details GET request with the invalid reference. | Request is rejected or reports no matching booking according to the contract. |
| 2 | Inspect the response body. | No unrelated booking information or sensitive data is returned. |

**Actual result:** Not available; proposed case.  
**Status:** Not executed.

## Portfolio notes

The suite demonstrates test case design, an end-to-end API workflow, request-contract validation, positive and negative coverage, expected versus actual results, and honest reporting of execution status.
