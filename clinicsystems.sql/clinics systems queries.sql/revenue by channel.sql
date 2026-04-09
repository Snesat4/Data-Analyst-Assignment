SELECT 
    sales_channel,
    SUM(amount) as revenue
FROM clinic_sales
WHERE YEAR(datetime) = 2021
GROUP BY sales_channel;