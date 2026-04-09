SELECT 
    bill_id,
    SUM(item_quantity * i.item_rate) AS bill_amount
FROM booking_commercials bc
JOIN items i ON bc.item_id = i.item_id
WHERE MONTH(bill_date) = 10
AND YEAR(bill_date) = 2021
GROUP BY bill_id
HAVING bill_amount > 1000;