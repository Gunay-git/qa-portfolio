# List Management Application — Manual UI Test Cases

## Scope

**Project:** List Management Application (anonymized training project)  
**Test level:** Functional user-interface testing  
**Source:** Twenty historical practice test cases and their accompanying test report.

The application allows a user to select alphabetic and numeric symbol types, choose a range, add items to a list, and clear the list. This suite retains the scenarios from the original training work, while standardizing the English terminology, test case IDs, procedures and expected results.

The application has not been retested for this portfolio edition. The original report records five defect observations, but does not map individual pass/fail outcomes to each case. Therefore, all current execution statuses are **Not run**, and historical observations are recorded separately. Priorities and example fixture values are suggested, not original execution data.

## General preconditions

- Open an authorized training instance of the application.
- Start each case independently with a known UI state and an empty list.
- Verify the target application's current requirements before execution.
- Use only synthetic test data.

## Suite A — Range dropdown

**Procedure A**

1. Open the application and select only the symbol type specified in the test case.
2. Open the Range dropdown.
3. Check that the target option is available and, where specified, in the expected position.
4. Select the target option and verify the displayed selection.

| ID | Test case | Test data: Symbols | Range option | Expected result | Priority | Status |
| --- | --- | --- | --- | --- | --- | --- |
| LB-01 | Select the no-range option | Alphabetic only | `<none>` | Option is first in the dropdown and displayed after selection. | Medium | Not run |
| LB-02 | Select All for alphabetic symbols | Alphabetic only | All | Option is second and displayed after selection. | Medium | Not run |
| LB-03 | Select the first alphabetic range | Alphabetic only | a–m | Option is third and displayed after selection. | Medium | Not run |
| LB-04 | Select the second alphabetic range | Alphabetic only | n–z | Option is fourth and displayed after selection. | Medium | Not run |
| LB-05 | Select All for numeric symbols | Numeric only | All | Option is second and displayed after selection. | Medium | Not run |
| LB-06 | Select the first numeric range | Numeric only | 0–100 | Selected value is displayed as 0–100. | Medium | Not run |
| LB-07 | Select the second numeric range | Numeric only | 101–200 | Selected value is displayed as 101–200. | Medium | Not run |
| LB-08 | Select the third numeric range | Numeric only | 201–300 | Selected value is displayed as 201–300. | Medium | Not run |
| LB-09 | Select the upper numeric range | Numeric only | 300–9999 | Selected value is displayed as 300–9999 according to the historical case. | Medium | Not run |

**Requirement clarification:** The original cases list both 201–300 and 300–9999. Confirm the intended handling of the overlapping boundary value 300 before assigning a defect to that behavior.

## Suite B — Range selection and Add to list input

**Additional preconditions:** Both Alphabetic and Numeric can be selected; Sort order can be set to Descending.

**Procedure B**

1. Open the application, select Descending sort order, and enable both Alphabetic and Numeric symbols.
2. Open the Range dropdown and select the option specified below.
3. Check its position in the dropdown as described in the historical case.
4. Observe the Add to list input without typing into it.

The original test report expected ranges to transfer automatically into the input. Treat that expectation as historical and confirm it against the actual product requirement before assigning Pass or Fail.

| ID | Test case | Test data: Range | Expected result based on historical notes | Priority | Status |
| --- | --- | --- | --- | --- | --- |
| LB-10 | Reflect All in the input | All (first option) | The selected range label appears in the Add to list input. | Medium | Not run |
| LB-11 | Reflect the first numeric range | 0–100 (second option) | The selected range label appears in the Add to list input. | Medium | Not run |
| LB-12 | Reflect the second numeric range | 101–200 (third option) | The selected range label appears in the Add to list input. | Medium | Not run |
| LB-13 | Reflect the third numeric range | 201–300 (fourth option) | The selected range label appears in the Add to list input. | Medium | Not run |
| LB-14 | Reflect the upper numeric range | 300–9999 (fifth option) | The selected range label appears in the Add to list input. | Medium | Not run |
| LB-15 | Reflect the first alphabetic range | a–m (sixth option) | The selected range label appears in the Add to list input. | Medium | Not run |
| LB-16 | Reflect the second alphabetic range | n–z (seventh option) | The selected range label appears in the Add to list input. | Medium | Not run |

**Requirement clarification:** The source does not establish whether the input should contain the range label or accept only individual symbols/values. Confirm the intended input behavior before testing. This suite retains the original expectation without claiming that it is a confirmed product requirement.

## Suite C — Clear the list after adding an item

**Additional preconditions:** The list is empty and the selected range supports a valid test item.

**Procedure C**

1. Set Sort order to Descending and enable both Alphabetic and Numeric symbols.
2. Select the range specified in the test case.
3. Enter the suggested valid test item (or a contract-valid equivalent).
4. Press Add to list and confirm that the item was added.
5. Press Clear list.
6. Verify that the list is empty and that the removed item is no longer visible.

The original cases used range labels as input without specifying valid individual values. The synthetic samples below make the clear-list scenario executable if those values are supported by the training application's input rules.

| ID | Test case | Test data: Range | Example item | Expected result | Priority | Status |
| --- | --- | --- | --- | --- | --- | --- |
| LB-17 | Clear a list using All | All | 42 | The item is added, then removed; the list is empty after clearing. | High | Not run |
| LB-18 | Clear a list using the first numeric range | 0–100 | 50 | The item is added, then removed; the list is empty after clearing. | High | Not run |
| LB-19 | Clear a list using the second numeric range | 101–200 | 150 | The item is added, then removed; the list is empty after clearing. | High | Not run |
| LB-20 | Clear a list using the third numeric range | 201–300 | 250 | The item is added, then removed; the list is empty after clearing. | High | Not run |

## Historical test report summary

The accompanying historical report records 20 authored test cases and five defect observations:

| Observation | Area | Historical finding |
| --- | --- | --- |
| H-01 | Range dropdown | A defect was reported for the 300–9999 range. The exact observed behavior is not specified in the summary. |
| H-02 | Sort order | A defect was reported for Descending order with Alphabetic symbols. |
| H-03 | Sort order | A defect was reported for Descending order with both Alphabetic and Numeric symbols. |
| H-04 | Sort order | A defect was reported for Descending order with Numeric symbols. |
| H-05 | Add to list | Range selections reportedly did not transfer automatically into the Add to list input. Intended behavior requires confirmation. |

These observations are historical, not newly reproduced defects. The summary does not specify exact failed-case IDs, detailed actual results, or the number of passed tests, so no pass rate is calculated.

## Follow-up coverage

After confirming requirements, consider dedicated tests for ascending and descending ordering with mixed input, values below/at/above each numeric boundary, empty and invalid input, and clearing a list with multiple items. These are suggested extensions, not part of the original 20 cases.

