WITH revenue AS (
    SELECT MONTH(datetime) as month, SUM(amount) as rev
    FROM clinic_sales
    GROUP BY month
),
expense AS (
    SELECT MONTH(datetime) as month, SUM(amount) as exp
    FROM expenses
    GROUP BY month
)
SELECT 
    r.month,
    r.rev,
    e.exp,
    (r.rev - e.exp) as profit,
    CASE 
        WHEN (r.rev - e.exp) > 0 THEN 'Profitable'
        ELSE 'Not Profitable'
    END as status
FROM revenue r
JOIN expense e ON r.month = e.month;