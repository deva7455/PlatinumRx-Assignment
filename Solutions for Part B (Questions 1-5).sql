
SELECT
    sales_channel,
    SUM(amount) AS total_revenue
FROM
    clinic_sales
WHERE
    
    FORMAT(datetime, 'yyyy') = '2022'
GROUP BY
    sales_channel
ORDER BY
    total_revenue DESC;


SELECT TOP 10
    cs.uid,
    c.name,
    SUM(cs.amount) AS total_spent
FROM
    clinic_sales cs
JOIN
    customer c ON cs.uid = c.uid
WHERE
    
    FORMAT(cs.datetime, 'yyyy') = '2022'
GROUP BY
    cs.uid, c.name
ORDER BY
    total_spent DESC;


WITH MonthlyRevenue AS (
    SELECT
        FORMAT(datetime, 'yyyy-MM') AS month_key,
        SUM(amount) AS total_revenue
    FROM
        clinic_sales
    WHERE
        FORMAT(datetime, 'yyyy') = '2022' 
    GROUP BY
        FORMAT(datetime, 'yyyy-MM') 
),
MonthlyExpenses AS (
    SELECT
        FORMAT(datetime, 'yyyy-MM') AS month_key,
        SUM(amount) AS total_expense
    FROM
        expenses
    WHERE
        FORMAT(datetime, 'yyyy') = '2022' 
    GROUP BY
        FORMAT(datetime, 'yyyy-MM') 
)
SELECT
    COALESCE(r.month_key, e.month_key) AS analysis_month,
    COALESCE(r.total_revenue, 0.0) AS revenue,
    COALESCE(e.total_expense, 0.0) AS expense,
    (COALESCE(r.total_revenue, 0.0) - COALESCE(e.total_expense, 0.0)) AS profit,
    CASE
        WHEN (COALESCE(r.total_revenue, 0.0) - COALESCE(e.total_expense, 0.0)) > 0 THEN 'Profitable'
        WHEN (COALESCE(r.total_revenue, 0.0) - COALESCE(e.total_expense, 0.0)) < 0 THEN 'Not-Profitable'
        ELSE 'Break-Even'
    END AS status
FROM
    MonthlyRevenue r
FULL OUTER JOIN 
    MonthlyExpenses e ON r.month_key = e.month_key
ORDER BY
    analysis_month;


WITH ClinicMonthlyProfit AS (
    --
    SELECT
        c.cid,
        c.city,
        c.clinic_name,
        COALESCE(SUM(cs.amount), 0) AS revenue,
        COALESCE(SUM(exp.amount), 0) AS expense,
        (COALESCE(SUM(cs.amount), 0) - COALESCE(SUM(exp.amount), 0)) AS net_profit
    FROM
        clinics c
    LEFT JOIN clinic_sales cs ON c.cid = cs.cid AND FORMAT(cs.datetime, 'yyyy-MM') = '2022-09'
    LEFT JOIN expenses exp ON c.cid = exp.cid AND FORMAT(exp.datetime, 'yyyy-MM') = '2022-09' 
    GROUP BY
        c.cid, c.city, c.clinic_name
    HAVING
        (COALESCE(SUM(cs.amount), 0) + COALESCE(SUM(exp.amount), 0)) > 0
),
RankedProfit AS (
    
    SELECT
        *,
        RANK() OVER (PARTITION BY city ORDER BY net_profit DESC) as rn_most
    FROM
        ClinicMonthlyProfit
)
SELECT
    '2022-09' AS analysis_month,
    city,
    clinic_name,
    net_profit
FROM
    RankedProfit
WHERE
    rn_most = 1 
ORDER BY
    city, net_profit DESC;


WITH ClinicMonthlyProfit AS (
    
    SELECT
        c.cid,
        c.state,
        c.clinic_name,
        (COALESCE(SUM(cs.amount), 0) - COALESCE(SUM(exp.amount), 0)) AS net_profit
    FROM
        clinics c
    LEFT JOIN clinic_sales cs ON c.cid = cs.cid AND FORMAT(cs.datetime, 'yyyy-MM') = '2022-09' 
    LEFT JOIN expenses exp ON c.cid = exp.cid AND FORMAT(exp.datetime, 'yyyy-MM') = '2022-09' 
    GROUP BY
        c.cid, c.state, c.clinic_name
    HAVING
        (COALESCE(SUM(cs.amount), 0) + COALESCE(SUM(exp.amount), 0)) > 0 
),
RankedProfit AS (
    
    SELECT
        *,
        DENSE_RANK() OVER (PARTITION BY state ORDER BY net_profit ASC) as dr_least
    FROM
        ClinicMonthlyProfit
)
SELECT
    '2022-09' AS analysis_month,
    state,
    clinic_name,
    net_profit
FROM
    RankedProfit
WHERE
    dr_least = 2 
ORDER BY
    state, net_profit ASC;