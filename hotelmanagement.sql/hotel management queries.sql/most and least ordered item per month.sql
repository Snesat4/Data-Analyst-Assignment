WITH item_counts AS (
    SELECT 
        MONTH(bc.bill_date) as month,
        i.item_name,
        SUM(bc.item_quantity) as total_qty
    FROM booking_commercials bc
    JOIN items i ON bc.item_id = i.item_id
    WHERE YEAR(bc.bill_date) = 2021
    GROUP BY month, i.item_name
),
ranked AS (
    SELECT *,
        RANK() OVER (PARTITION BY month ORDER BY total_qty DESC) as max_rank,
        RANK() OVER (PARTITION BY month ORDER BY total_qty ASC) as min_rank
    FROM item_counts
)
SELECT * FROM ranked
WHERE max_rank = 1 OR min_rank = 1;