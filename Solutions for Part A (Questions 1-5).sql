
WITH RankedBookings AS (
    SELECT
        b.user_id,
        b.room_no,
        b.booking_date,
        
        ROW_NUMBER() OVER (PARTITION BY b.user_id ORDER BY b.booking_date DESC) as rn
    FROM
        bookings b
)
SELECT
    u.user_id,
    u.name, 
    rb.room_no AS last_booked_room_no
FROM
    users u
LEFT JOIN 
    RankedBookings rb ON u.user_id = rb.user_id AND rb.rn = 1
ORDER BY
    u.user_id;


SELECT
    b.booking_id,
    SUM(bc.item_quantity * i.item_rate) AS total_billing_amount
FROM
    bookings b
JOIN
    booking_commercials bc ON b.booking_id = bc.booking_id
JOIN
    items i ON bc.item_id = i.item_id
WHERE
    
    b.booking_date >= '2021-11-01 00:00:00' AND b.booking_date < '2021-12-01 00:00:00'
GROUP BY
    b.booking_id
ORDER BY
    b.booking_id;


SELECT
    bc.bill_id,
    SUM(bc.item_quantity * i.item_rate) AS bill_amount
FROM
    booking_commercials bc
JOIN
    items i ON bc.item_id = i.item_id
WHERE
    
    bc.bill_date >= '2021-10-01 00:00:00' AND bc.bill_date < '2021-11-01 00:00:00'
GROUP BY
    bc.bill_id
HAVING
    
    SUM(bc.item_quantity * i.item_rate) > 1000
ORDER BY
    bill_amount DESC;


WITH MonthlyItemSales AS (
    
    SELECT
        FORMAT(bc.bill_date, 'yyyy-MM') AS sales_month, 
        bc.item_id,
        i.item_name,
        SUM(bc.item_quantity) AS total_quantity_sold
    FROM
        booking_commercials bc
    JOIN
        items i ON bc.item_id = i.item_id
    WHERE
        bc.bill_date >= '2021-01-01' AND bc.bill_date < '2022-01-01'
    GROUP BY
        FORMAT(bc.bill_date, 'yyyy-MM'), bc.item_id, i.item_name
),
RankedSales AS (
    
    SELECT
        sales_month,
        item_name,
        total_quantity_sold,
        RANK() OVER (PARTITION BY sales_month ORDER BY total_quantity_sold DESC) AS rn_most,
        RANK() OVER (PARTITION BY sales_month ORDER BY total_quantity_sold ASC) AS rn_least
    FROM
        MonthlyItemSales
)
SELECT
    sales_month,
    'Most Ordered' AS rank_type,
    item_name,
    total_quantity_sold
FROM
    RankedSales
WHERE
    rn_most = 1 
UNION ALL
SELECT
    sales_month,
    'Least Ordered' AS rank_type,
    item_name,
    total_quantity_sold
FROM
    RankedSales
WHERE
    rn_least = 1 AND total_quantity_sold > 0 
ORDER BY
    sales_month, rank_type DESC;


WITH MonthlyBillTotals AS (
    
    SELECT
        bc.bill_id,
        b.user_id,
        u.name AS user_name,
        FORMAT(bc.bill_date, 'yyyy-MM') AS bill_month, 
        SUM(bc.item_quantity * i.item_rate) AS total_bill_value
    FROM
        booking_commercials bc
    JOIN
        items i ON bc.item_id = i.item_id
    JOIN
        bookings b ON bc.booking_id = b.booking_id
    JOIN
        users u ON b.user_id = u.user_id
    WHERE
        bc.bill_date >= '2021-01-01' AND bc.bill_date < '2022-01-01'
    GROUP BY
        bc.bill_id, b.user_id, u.name, FORMAT(bc.bill_date, 'yyyy-MM')
),
RankedBills AS (
    
    SELECT
        bill_month,
        user_id,
        user_name,
        total_bill_value,
        
        DENSE_RANK() OVER (PARTITION BY bill_month ORDER BY total_bill_value DESC) as dr
    FROM
        MonthlyBillTotals
)
SELECT
    bill_month,
    user_id,
    user_name,
    total_bill_value
FROM
    RankedBills
WHERE
    dr = 2
ORDER BY
    bill_month, total_bill_value DESC;