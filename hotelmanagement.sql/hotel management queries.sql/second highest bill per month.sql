WITH bill_data AS (
    SELECT 
        MONTH(bill_date) as month,
        bill_id,
        SUM(item_quantity * i.item_rate) as total_bill
    FROM booking_commercials bc
    JOIN items i ON bc.item_id = i.item_id
    WHERE YEAR(bill_date) = 2021
    GROUP BY month, bill_id
),
ranked AS (
    SELECT *,
           RANK() OVER (PARTITION BY month ORDER BY total_bill DESC) as rnk
    FROM bill_data
)
SELECT * FROM ranked WHERE rnk = 2;