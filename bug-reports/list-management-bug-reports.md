# List Management Application — Bug Reports

## Scope and evidence

**Project:** List Management Application (anonymized training project)  
**Test type:** Manual functional UI testing  
**Source:** Five historical defect reports from the original training work.  
**Environment:** Original training application; software build, operating system and exact execution date were not recorded in the reports.

These reports preserve the documented expected and actual results and normalize the steps and IDs for a QA portfolio. All findings are historical and have not been reproduced during the preparation of this portfolio. Severity and priority are suggested triage values, not original assignments. Original screenshots are intentionally omitted to preserve anonymity. Confirm the current functional requirements before retesting.

Related documentation: [Manual UI test cases](../manual-testing/list-management-manual-test-cases.md).

## Defect overview

| ID | Summary | Area | Suggested severity | Suggested priority |
| --- | --- | --- | --- | --- |
| LM-BR-01 | Upper numeric range overlaps the preceding range at 300 | Range validation | Medium | Medium |
| LM-BR-02 | Descending sort displays ascending ranges in Alphabetic mode | Sorting | Medium | High |
| LM-BR-03 | Descending sort displays ascending ranges in mixed mode | Sorting | Medium | High |
| LM-BR-04 | Descending sort displays ascending ranges in Numeric mode | Sorting | Medium | High |
| LM-BR-05 | Selecting a numeric range leaves Add to list input empty | UI interaction | Medium (provisional) | Medium (provisional) |

## LM-BR-01 — Upper numeric range overlaps the preceding range at 300

**Severity:** Medium (suggested)  
**Priority:** Medium (suggested)  
**Environment:** Original training application; version and OS not recorded.  
**Preconditions:** The application is open, and both Alphabetic and Numeric symbols are supported.  
**Related coverage:** LB-09 and LB-14; the historical defect report clarifies the expected lower boundary.

### Steps to reproduce

1. Set Sort order to Descending.
2. Enable both Alphabetic and Numeric under Symbols.
3. Open the Range dropdown.
4. Inspect the numeric range following 201–300 and select the displayed upper range.

**Expected result (original report):** The next range is 301–9999, so the two adjacent ranges do not overlap.

**Actual result (original report):** The next range is displayed as 300–9999, overlapping 201–300 at the boundary value 300.

**Impact:** The user cannot unambiguously determine which range contains 300 from the labels. Whether the underlying validation or filtering is also affected is not established.

**Status:** Historical observation; not retested.  
**Evidence:** Original report text; original screenshots excluded.

## LM-BR-02 — Descending sort displays ascending ranges in Alphabetic mode

**Severity:** Medium (suggested)  
**Priority:** High (suggested)  
**Environment:** Original training application; version and OS not recorded.  
**Preconditions:** The application is open.

### Steps to reproduce

1. Set Sort order to Descending.
2. Select Alphabetic only under Symbols.
3. Open the Range dropdown.
4. Observe the ordering of the range options.

**Expected result (original report):** The applicable alphabetic ranges are displayed in descending order.

**Actual result (original report):** The range options are displayed in ascending order despite the Descending selection.

**Impact:** The selected sorting preference is not reflected in the Range dropdown.

**Status:** Historical observation; not retested.  
**Evidence:** Original report text. Exact displayed sequence was not recorded in the text.

## LM-BR-03 — Descending sort displays ascending ranges in mixed mode

**Severity:** Medium (suggested)  
**Priority:** High (suggested)  
**Environment:** Original training application; version and OS not recorded.  
**Preconditions:** The application is open, and both symbol types can be enabled.

### Steps to reproduce

1. Set Sort order to Descending.
2. Enable both Numeric and Alphabetic under Symbols.
3. Open the Range dropdown.
4. Observe the ordering of the range options.

**Expected result (original report):** The applicable ranges are displayed in descending order, following the specified mixed-mode sorting rules.

**Actual result (original report):** The options are displayed in ascending order despite the Descending selection.

**Impact:** Sorting does not match the selected preference when both symbol types are enabled.

**Status:** Historical observation; not retested.  
**Evidence:** Original report text. The intended relative ordering of alphabetic and numeric groups is not fully specified.

## LM-BR-04 — Descending sort displays ascending ranges in Numeric mode

**Severity:** Medium (suggested)  
**Priority:** High (suggested)  
**Environment:** Original training application; version and OS not recorded.  
**Preconditions:** The application is open.

### Steps to reproduce

1. Set Sort order to Descending.
2. Select Numeric only under Symbols.
3. Open the Range dropdown.
4. Observe the ordering of the numeric ranges.

**Expected result (original report):** Numeric ranges are displayed in descending order.

**Actual result (original report):** Numeric ranges are displayed in ascending order despite the Descending selection.

**Impact:** The Range dropdown ignores the selected numeric sorting preference.

**Status:** Historical observation; not retested.  
**Evidence:** Original report text.

## LM-BR-05 — Selecting a numeric range leaves the Add to list input empty

**Severity:** Medium (provisional)  
**Priority:** Medium (provisional)  
**Environment:** Original training application; version and OS not recorded.  
**Preconditions:** The application is open, and Add to list input is empty.  
**Related coverage:** Suite B in the manual test case document covers the related transfer behavior under different settings.

### Steps to reproduce

1. Set Sort order to Ascending.
2. Select Numeric only under Symbols.
3. Open the Range dropdown and select 0–100.
4. Inspect the Add to list input without typing into it.

**Expected result (original report):** The selected range, 0–100, is automatically displayed in the Add to list input.

**Actual result (original report):** The Add to list input remains empty.

**Impact:** If automatic transfer is a confirmed requirement, the input does not populate as expected.

**Requirement clarification:** The product specification must confirm whether selecting a range should populate the input with a range label or merely restrict allowed user input. Until that is confirmed, the defect classification is provisional.

**Status:** Historical observation; requirement clarification and retest pending.  
**Evidence:** Original report text.

## Triage and retest recommendations

- Retest LM-BR-01 using the documented range labels and values around 299, 300 and 301. Confirm both the display and any actual input-validation behavior separately.
- LM-BR-02, LM-BR-03 and LM-BR-04 describe similar behavior across different symbol configurations. Investigate a possible common cause, but keep their coverage distinct until confirmed.
- Confirm the intended Add to list behavior before retesting LM-BR-05.
- Record exact environment, result, reproducibility and anonymized evidence during future authorized test runs. Do not infer defect fixes or a pass rate from historical notes.

