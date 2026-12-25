# Password Change — API Testing Checklist

## Scope

- **Project:** Sploteam (anonymized portfolio sample)
- **Feature:** Password change
- **Method:** POST
- **Tools:** Insomnia and Swagger
- **Test techniques:** Positive and negative testing, required-field validation, boundary value analysis, password complexity validation.

This checklist is adapted from historical practice documentation. No live API was called during preparation of this portfolio sample. The original notes reported two defects; other execution results are not recorded here. All credentials, internal endpoints and screenshots have been excluded.

## Preconditions

- A dedicated test account exists in an authorized test environment.
- The tester knows the account's current password and can authenticate.
- Use synthetic test passwords only.
- Confirm the current password policy and the API contract before execution.
- Reset the test account to a known state between cases when needed.

## Checklist

The historical notes specify a minimum length of eight characters and checks involving uppercase Latin letters and digits. Expected outcomes below describe intended behavior; the precise error response must be checked against the current API contract.

| ID | Scenario | Test input | Expected result |
| --- | --- | --- | --- |
| PC-01 | Change password with valid data | Valid current password; valid new password; matching confirmation | Password is changed successfully. |
| PC-02 | Leave current password empty | Empty current password; valid matching new passwords | Request is rejected; password remains unchanged. |
| PC-03 | Leave new password empty | Valid current password; empty new password; valid confirmation | Request is rejected; password remains unchanged. |
| PC-04 | Leave password confirmation empty | Valid current password and new password; empty confirmation | Request is rejected; password remains unchanged. |
| PC-05 | Leave all fields empty | Empty current password, new password and confirmation | Request is rejected; password remains unchanged. |
| PC-06 | Submit a seven-character new password | Valid current password; matching seven-character new passwords | Password below the eight-character minimum is rejected. |
| PC-07 | Submit a password without uppercase letters and digits | Valid current password; matching lowercase-only new passwords | Password that violates the documented complexity checks is rejected. |
| PC-08 | Submit null for the new password and confirmation | Valid current password; JSON null for both new-password fields | Request is rejected; password remains unchanged. |
| PC-09 | Submit a digits-only new password | Valid current password; matching nine-digit new passwords | Password without letters is rejected if required by the password policy. |

### Suggested additional coverage (not executed)

| ID | Scenario | Expected result |
| --- | --- | --- |
| PC-10 | Submit a compliant eight-character new password | Request succeeds if eight characters is the minimum and all other requirements are met. |
| PC-11 | Submit different new password and confirmation values | Request is rejected; password remains unchanged. |
| PC-12 | Submit an incorrect current password | Request is rejected; password remains unchanged. |
| PC-13 | Submit the request without authentication | Unauthorized request is rejected; password remains unchanged. |
| PC-14 | Verify account authentication after a successful password change | New password works; previous password no longer works. |

## Historical defect observations

The following are summaries of the original bug reports, not newly reproduced findings. The historical notes stated HTTP 422 as the expected response and HTTP 200 as the actual response. Current reproduction and independent confirmation of the stored password change are pending.

### BR-01 — API returns HTTP 200 for a password shorter than eight characters

**Related checklist item:** PC-06  
**Environment:** Insomnia and Sploteam Swagger (historical)  
**Status:** Historical observation; not retested.

**Steps to reproduce in an authorized test environment:**

1. Authenticate using a dedicated test account.
2. Provide the correct current password.
3. Set the new password and confirmation to the same seven-character test value.
4. Submit the password-change POST request.

**Expected result (original report):** HTTP 422; invalid password rejected.  
**Actual result (original report):** HTTP 200 returned.  
**Impact:** The API appears to accept a password below the documented minimum length. Verify whether the password is actually changed.

### BR-02 — API returns HTTP 200 for a digits-only password

**Related checklist item:** PC-09  
**Environment:** Insomnia and Sploteam Swagger (historical)  
**Status:** Historical observation; not retested.

**Steps to reproduce in an authorized test environment:**

1. Authenticate using a dedicated test account.
2. Provide the correct current password.
3. Set the new password and confirmation to the same nine-digit test value.
4. Submit the password-change POST request.

**Expected result (original report):** HTTP 422; invalid password rejected.  
**Actual result (original report):** HTTP 200 returned.  
**Impact:** The API appears to accept a password composed solely of digits despite the historical complexity checks. Confirm the password policy and whether the password is actually changed.

## Portfolio notes

This sample demonstrates test design for an API feature, including positive and negative scenarios, boundary tests, and defect reporting. It does not claim that any current service was tested or that the historical defects remain open.
