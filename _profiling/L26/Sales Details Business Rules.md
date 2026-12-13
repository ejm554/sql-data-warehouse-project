# Sales Details Business Rules

## Document control

| Field | Value |
|---|---|
| Document ID | BRD-SALES-001 |
| Version | 1.0 |
| Status | Final |
| Date | 2026-12-13 |
| Author | Data Engineer |
| Business owner | Sales Operations Manager |
| Applies to | `crm_sales_details`, from Bronze to Silver |

## Purpose and scope

These business rules define valid sales, quantity and price data, and how to repair values that are not valid. Raw data in Bronze is not changed. Dates, keys and order numbers are out of scope.

## Terms

| Term | Column | Meaning |
|---|---|---|
| Sales | `sls_sales` | Total amount for one order line |
| Quantity | `sls_quantity` | Number of units on the order line |
| Price | `sls_price` | Amount for one unit |
| Invalid value | Any of the three | A value that is `NULL`, zero or negative |

## Valid data

| ID | Business rule | Reason |
|---|---|---|
| BR-01 | Sales must equal Quantity × Price. | Totals must agree with their parts. |
| BR-02 | Sales, Quantity and Price must each be greater than zero and not `NULL`. | Reports need usable amounts. |

## Data repair

| ID | Business rule | Example |
|---|---|---|
| BR-03 | A negative Price must be changed to a positive Price of the same amount. | -21 becomes 21 |
| BR-04 | A Price that is zero or `NULL` must be calculated as Sales ÷ Quantity. | Sales 10, Quantity 2 gives Price 5 |
| BR-05 | A Sales value that is invalid or breaks BR-01 must be calculated as Quantity × positive Price. | Sales 40, Quantity 1, Price 2 gives Sales 2 |

## Assumptions

The business rules above are complete only if these assumptions are true.

| ID | Assumption | If not true |
|---|---|---|
| A-01 | A negative Price is a sign error, not a return or credit. | BR-03 would overstate sales. |
| A-02 | Quantity is always valid in the source data. | A repair rule for Quantity would be needed. |
| A-03 | Price is never zero in the source data. | The cleanse query would set Sales to zero. |
| A-04 | When Price is negative, zero or `NULL`, Sales is correct. For a negative Price, Sales equals Quantity × the positive Price. | Price or Sales could not be repaired reliably. |
| A-05 | When Price is zero or `NULL`, Sales divides evenly by Quantity. | A rounding rule would be needed. |

## Acceptance criteria

- Every row in Silver meets BR-01 and BR-02.
- The Silver data quality check for these rules returns no rows.
