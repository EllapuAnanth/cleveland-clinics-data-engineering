
SELECT
    COUNT(*) AS total_billing_records,

    COUNT(*) FILTER (
        WHERE ROUND(
            total_bill - (
                amount_covered + out_of_pocket_expenses
            ), 2
        ) = 0
    ) AS reconciled_records,

    COUNT(*) FILTER (
        WHERE ROUND(
            total_bill - (
                amount_covered + out_of_pocket_expenses
            ), 2
        ) <> 0
    ) AS mismatched_records,

    ROUND(
        SUM(total_bill), 2
    ) AS total_billed_amount,

    ROUND(
        SUM(amount_covered), 2
    ) AS total_amount_covered,

    ROUND(
        SUM(out_of_pocket_expenses), 2
    ) AS total_out_of_pocket

FROM hospital.billing;
