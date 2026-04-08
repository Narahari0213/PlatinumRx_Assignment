-- Q1: Revenue from each sales channel in a given year (2021)

SELECT 
    sales_channel,
    SUM(amount) AS total_revenue
FROM clinic_sales
WHERE strftime('%Y', datetime) = '2021'
GROUP BY sales_channel;



-- Q2: Top 10 most valuable customers in a given year (2021)

SELECT 
    uid,
    SUM(amount) AS total_spent
FROM clinic_sales
WHERE strftime('%Y', datetime) = '2021'
GROUP BY uid
ORDER BY total_spent DESC
LIMIT 10;



-- Q3: Month-wise revenue, expense, profit, and status (2021)

WITH revenue AS (
    SELECT 
        strftime('%m', datetime) AS month,
        SUM(amount) AS total_revenue
    FROM clinic_sales
    WHERE strftime('%Y', datetime) = '2021'
    GROUP BY month
),
expenses_data AS (
    SELECT 
        strftime('%m', datetime) AS month,
        SUM(amount) AS total_expense
    FROM expenses
    WHERE strftime('%Y', datetime) = '2021'
    GROUP BY month
)

SELECT 
    r.month,
    r.total_revenue,
    IFNULL(e.total_expense, 0) AS total_expense,
    (r.total_revenue - IFNULL(e.total_expense, 0)) AS profit,
    CASE 
        WHEN (r.total_revenue - IFNULL(e.total_expense, 0)) > 0 THEN 'Profit'
        ELSE 'Loss'
    END AS status
FROM revenue r
LEFT JOIN expenses_data e ON r.month = e.month;



-- Q4: Most profitable clinic for each city (based on revenue)

SELECT *
FROM (
    SELECT 
        c.city,
        c.clinic_name,
        cs.cid,
        SUM(cs.amount) AS total_revenue,
        RANK() OVER (
            PARTITION BY c.city 
            ORDER BY SUM(cs.amount) DESC
        ) AS rnk
    FROM clinic_sales cs
    JOIN clinics c ON cs.cid = c.cid
    WHERE strftime('%Y', cs.datetime) = '2021'
    GROUP BY c.city, cs.cid
)
WHERE rnk = 1;



-- Q5: Second least profitable clinic for each state

SELECT *
FROM (
    SELECT 
        c.state,
        c.clinic_name,
        cs.cid,
        SUM(cs.amount) AS total_revenue,
        RANK() OVER (
            PARTITION BY c.state 
            ORDER BY SUM(cs.amount) ASC
        ) AS rnk
    FROM clinic_sales cs
    JOIN clinics c ON cs.cid = c.cid
    WHERE strftime('%Y', cs.datetime) = '2021'
    GROUP BY c.state, cs.cid
)
WHERE rnk = 2;