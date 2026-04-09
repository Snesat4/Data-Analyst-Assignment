WITH revenue AS (
    SELECT 
        cid,
        SUM(amount) AS total_revenue
    FROM clinic_sales
    WHERE MONTH(datetime) = 9 AND YEAR(datetime) = 2021
    GROUP BY cid
),
expense AS (
    SELECT 
        cid,
        SUM(amount) AS total_expense
    FROM expenses
    WHERE MONTH(datetime) = 9 AND YEAR(datetime) = 2021
    GROUP BY cid
),
profit_data AS (
    SELECT 
        c.cid,
        c.state,
        COALESCE(r.total_revenue, 0) AS revenue,
        COALESCE(e.total_expense, 0) AS expense,
        (COALESCE(r.total_revenue, 0) - COALESCE(e.total_expense, 0)) AS profit
    FROM clinics c
    LEFT JOIN revenue r ON c.cid = r.cid
    LEFT JOIN expense e ON c.cid = e.cid
),
ranked AS (
    SELECT *,
           RANK() OVER (PARTITION BY state ORDER BY profit ASC) AS rnk
    FROM profit_data
)
SELECT *
FROM ranked
WHERE rnk = 2;